#!/bin/bash

# Portfolio Undeployment Script for Kubernetes
# This script will remove the portfolio deployment from Kubernetes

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
DEPLOYMENT_TYPE="${1:-ingress}"  # gateway or ingress (default: ingress)

echo -e "${RED}================================================${NC}"
echo -e "${RED}  Portfolio Undeployment Script${NC}"
echo -e "${RED}  This will DELETE all portfolio resources${NC}"
echo -e "${RED}================================================${NC}\n"

# Confirm deletion
read -p "Are you sure you want to undeploy portfolio? (yes/no): " -r
echo
if [[ ! $REPLY =~ ^[Yy][Ee][Ss]$ ]]; then
    echo -e "${BLUE}Undeployment cancelled${NC}"
    exit 0
fi

echo -e "${YELLOW}[1/4] Uninstalling Helm release...${NC}"
if helm list -n ${NAMESPACE} | grep -q ${RELEASE_NAME}; then
    helm uninstall ${RELEASE_NAME} -n ${NAMESPACE}
    echo -e "${GREEN}✓ Helm release uninstalled${NC}\n"
else
    echo -e "${YELLOW}⚠ Helm release not found${NC}\n"
fi

echo -e "${YELLOW}[2/4] Removing Ingress resources...${NC}"
if [ "${DEPLOYMENT_TYPE}" == "ingress" ]; then
    kubectl delete -f k8s/ingress-with-ssl.yaml -n ${NAMESPACE} --ignore-not-found=true
    echo -e "${GREEN}✓ Ingress removed${NC}\n"
else
    echo -e "${YELLOW}⚠ Skipping Ingress (using Gateway)${NC}\n"
fi

echo -e "${YELLOW}[3/4] Removing Gateway resources...${NC}"
if [ "${DEPLOYMENT_TYPE}" == "gateway" ]; then
    kubectl delete -f k8s/gateway.yaml --ignore-not-found=true
    echo -e "${GREEN}✓ Gateway removed${NC}\n"
else
    echo -e "${YELLOW}⚠ Skipping Gateway (using Ingress)${NC}\n"
fi

echo -e "${YELLOW}[4/4] Removing namespace...${NC}"
read -p "Do you want to delete the namespace '${NAMESPACE}'? (yes/no): " -r
echo
if [[ $REPLY =~ ^[Yy][Ee][Ss]$ ]]; then
    kubectl delete namespace ${NAMESPACE} --ignore-not-found=true
    echo -e "${GREEN}✓ Namespace removed${NC}\n"
else
    echo -e "${YELLOW}⚠ Namespace kept${NC}\n"
fi

echo -e "${BLUE}================================================${NC}"
echo -e "${GREEN}✓ Undeployment completed!${NC}"
echo -e "${BLUE}================================================${NC}\n"

echo -e "${YELLOW}Verify removal:${NC}"
echo -e "${BLUE}kubectl get all -n ${NAMESPACE}${NC}"

echo -e "\n${GREEN}Portfolio has been undeployed successfully!${NC}\n"

