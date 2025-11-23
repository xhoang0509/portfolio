#!/bin/bash

# Portfolio Deployment Script for Kubernetes
# Domain: xhoang.io.vn
# Image: xhoang0509/portfolio:1.0.2

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
NAMESPACE="portfolio"
RELEASE_NAME="portfolio"
DOMAIN="xhoang.io.vn"
DEPLOYMENT_TYPE="${1:-ingress}"  # gateway or ingress (default: ingress)

echo -e "${BLUE}================================================${NC}"
echo -e "${BLUE}  Portfolio Deployment Script${NC}"
echo -e "${BLUE}  Domain: ${DOMAIN}${NC}"
echo -e "${BLUE}  Deployment Type: ${DEPLOYMENT_TYPE}${NC}"
echo -e "${BLUE}================================================${NC}\n"

# Function to check if command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Check prerequisites
echo -e "${YELLOW}[1/7] Checking prerequisites...${NC}"
if ! command_exists kubectl; then
    echo -e "${RED}Error: kubectl is not installed${NC}"
    exit 1
fi

if ! command_exists helm; then
    echo -e "${RED}Error: helm is not installed${NC}"
    exit 1
fi

# Check kubectl connection
if ! kubectl cluster-info &>/dev/null; then
    echo -e "${RED}Error: Cannot connect to Kubernetes cluster${NC}"
    exit 1
fi

echo -e "${GREEN}✓ Prerequisites checked${NC}\n"

# Create namespace
echo -e "${YELLOW}[2/7] Creating namespace...${NC}"
kubectl create namespace ${NAMESPACE} --dry-run=client -o yaml | kubectl apply -f -
echo -e "${GREEN}✓ Namespace ${NAMESPACE} ready${NC}\n"

# Check deployment type and install prerequisites
if [ "${DEPLOYMENT_TYPE}" == "gateway" ]; then
    echo -e "${YELLOW}[3/7] Checking Istio installation...${NC}"
    if ! kubectl get namespace istio-system &>/dev/null; then
        echo -e "${YELLOW}Istio not found. Please install Istio first:${NC}"
        echo -e "${BLUE}istioctl install --set profile=default -y${NC}"
        exit 1
    fi
    echo -e "${GREEN}✓ Istio is installed${NC}\n"
    
    echo -e "${YELLOW}[4/7] Deploying Istio Gateway...${NC}"
    kubectl apply -f k8s/gateway.yaml
    echo -e "${GREEN}✓ Gateway deployed${NC}\n"
    
    VALUES_FILE="helm-charts/values-production.yaml"
else
    echo -e "${YELLOW}[3/7] Checking Nginx Ingress Controller...${NC}"
    if ! kubectl get namespace ingress-nginx &>/dev/null; then
        echo -e "${YELLOW}Installing Nginx Ingress Controller...${NC}"
        kubectl apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/controller-v1.9.4/deploy/static/provider/cloud/deploy.yaml
        echo -e "${YELLOW}Waiting for Ingress Controller to be ready...${NC}"
        kubectl wait --namespace ingress-nginx \
            --for=condition=ready pod \
            --selector=app.kubernetes.io/component=controller \
            --timeout=120s
    fi
    echo -e "${GREEN}✓ Nginx Ingress Controller is ready${NC}\n"
    
    echo -e "${YELLOW}[4/7] Skipping Gateway deployment (using Ingress)${NC}\n"
    
    VALUES_FILE="helm-charts/values-production-ingress.yaml"
fi

# Pull Docker image (verify it exists)
echo -e "${YELLOW}[5/7] Verifying Docker image...${NC}"
if docker pull xhoang0509/portfolio:1.0.2 &>/dev/null; then
    echo -e "${GREEN}✓ Docker image verified${NC}\n"
else
    echo -e "${YELLOW}⚠ Could not pull image locally (might be private or require auth)${NC}"
    echo -e "${YELLOW}  Kubernetes will try to pull it during deployment${NC}\n"
fi

# Deploy with Helm
echo -e "${YELLOW}[6/7] Deploying application with Helm...${NC}"
helm upgrade --install ${RELEASE_NAME} ./helm-charts \
    -f ./${VALUES_FILE} \
    --namespace ${NAMESPACE} \
    --create-namespace \
    --wait \
    --timeout 5m

echo -e "${GREEN}✓ Application deployed${NC}\n"

# Deploy Ingress if using ingress type
if [ "${DEPLOYMENT_TYPE}" == "ingress" ]; then
    echo -e "${YELLOW}[7/7] Deploying Kubernetes Ingress...${NC}"
    kubectl apply -f k8s/ingress-with-ssl.yaml -n ${NAMESPACE}
    echo -e "${GREEN}✓ Ingress deployed${NC}\n"
else
    echo -e "${YELLOW}[7/7] Skipping Ingress deployment (using Gateway)${NC}\n"
fi

# Show deployment status
echo -e "${BLUE}================================================${NC}"
echo -e "${GREEN}✓ Deployment completed successfully!${NC}"
echo -e "${BLUE}================================================${NC}\n"

echo -e "${YELLOW}Deployment Status:${NC}"
kubectl get all -n ${NAMESPACE}

echo -e "\n${YELLOW}Service Endpoints:${NC}"
kubectl get svc -n ${NAMESPACE}

if [ "${DEPLOYMENT_TYPE}" == "gateway" ]; then
    echo -e "\n${YELLOW}Gateway Status:${NC}"
    kubectl get gateway -n istio-system
    
    echo -e "\n${YELLOW}VirtualService Status:${NC}"
    kubectl get virtualservice -n ${NAMESPACE}
    
    echo -e "\n${YELLOW}Get External IP:${NC}"
    echo -e "${BLUE}kubectl get svc istio-ingressgateway -n istio-system${NC}"
else
    echo -e "\n${YELLOW}Ingress Status:${NC}"
    kubectl get ingress -n ${NAMESPACE}
    
    echo -e "\n${YELLOW}Get External IP:${NC}"
    echo -e "${BLUE}kubectl get svc ingress-nginx-controller -n ingress-nginx${NC}"
fi

echo -e "\n${YELLOW}Next Steps:${NC}"
echo -e "1. Get the EXTERNAL-IP from the command above"
echo -e "2. Add DNS A record: ${DOMAIN} -> EXTERNAL-IP"
echo -e "3. Wait for DNS propagation (5-30 minutes)"
echo -e "4. Test: ${BLUE}curl -I http://${DOMAIN}${NC}"

echo -e "\n${YELLOW}View logs:${NC}"
echo -e "${BLUE}kubectl logs -f deployment/${RELEASE_NAME} -n ${NAMESPACE}${NC}"

echo -e "\n${YELLOW}View pods:${NC}"
echo -e "${BLUE}kubectl get pods -n ${NAMESPACE}${NC}"

echo -e "\n${YELLOW}Port forward (for local testing):${NC}"
echo -e "${BLUE}kubectl port-forward svc/${RELEASE_NAME} 8080:80 -n ${NAMESPACE}${NC}"
echo -e "Then open: ${BLUE}http://localhost:8080${NC}"

echo -e "\n${GREEN}🎉 Portfolio deployed successfully!${NC}\n"

