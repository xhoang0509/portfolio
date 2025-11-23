.PHONY: help deploy-ingress deploy-gateway undeploy-ingress undeploy-gateway status logs port-forward clean test-image update scale

# Default configuration
NAMESPACE ?= portfolio
RELEASE_NAME ?= portfolio
IMAGE_TAG ?= 1.0.2
PORT ?= 8080

## help: Show this help message
help:
	@echo "Portfolio Kubernetes Deployment Makefile"
	@echo ""
	@echo "Usage: make [target]"
	@echo ""
	@echo "Targets:"
	@grep -E '^## ' $(MAKEFILE_LIST) | sed 's/## /  /'

## deploy-ingress: Deploy portfolio with Kubernetes Ingress (recommended)
deploy-ingress:
	@echo "Deploying portfolio with Kubernetes Ingress..."
	@chmod +x deploy.sh
	@./deploy.sh ingress

## deploy-gateway: Deploy portfolio with Istio Gateway
deploy-gateway:
	@echo "Deploying portfolio with Istio Gateway..."
	@chmod +x deploy.sh
	@./deploy.sh gateway

## undeploy-ingress: Remove portfolio deployment (Ingress)
undeploy-ingress:
	@chmod +x undeploy.sh
	@./undeploy.sh ingress

## undeploy-gateway: Remove portfolio deployment (Gateway)
undeploy-gateway:
	@chmod +x undeploy.sh
	@./undeploy.sh gateway

## status: Show deployment status
status:
	@echo "=== Deployment Status ==="
	@kubectl get all -n $(NAMESPACE)
	@echo ""
	@echo "=== Services ==="
	@kubectl get svc -n $(NAMESPACE)
	@echo ""
	@echo "=== Ingress ==="
	@kubectl get ingress -n $(NAMESPACE) 2>/dev/null || echo "No ingress found"
	@echo ""
	@echo "=== VirtualService ==="
	@kubectl get virtualservice -n $(NAMESPACE) 2>/dev/null || echo "No virtualservice found"

## logs: View application logs
logs:
	@kubectl logs -f deployment/$(RELEASE_NAME) -n $(NAMESPACE)

## port-forward: Forward port to local machine for testing
port-forward:
	@echo "Port forwarding to localhost:$(PORT)..."
	@echo "Open http://localhost:$(PORT) in your browser"
	@kubectl port-forward svc/$(RELEASE_NAME) $(PORT):80 -n $(NAMESPACE)

## shell: Get shell access to running pod
shell:
	@kubectl exec -it deployment/$(RELEASE_NAME) -n $(NAMESPACE) -- /bin/sh

## test-image: Test pulling the Docker image
test-image:
	@echo "Testing Docker image pull..."
	@docker pull xhoang0509/portfolio:$(IMAGE_TAG)

## update: Update deployment with new image tag
update:
	@echo "Updating deployment to image tag: $(IMAGE_TAG)"
	@helm upgrade $(RELEASE_NAME) ./helm-charts \
		-f ./helm-charts/values-production-ingress.yaml \
		--set image.tag=$(IMAGE_TAG) \
		--namespace $(NAMESPACE)

## scale: Scale deployment replicas
scale:
	@read -p "Enter number of replicas: " replicas; \
	kubectl scale deployment $(RELEASE_NAME) --replicas=$$replicas -n $(NAMESPACE)

## restart: Restart deployment
restart:
	@echo "Restarting deployment..."
	@kubectl rollout restart deployment/$(RELEASE_NAME) -n $(NAMESPACE)
	@kubectl rollout status deployment/$(RELEASE_NAME) -n $(NAMESPACE)

## describe: Describe deployment details
describe:
	@kubectl describe deployment $(RELEASE_NAME) -n $(NAMESPACE)

## events: Show recent events
events:
	@kubectl get events -n $(NAMESPACE) --sort-by='.lastTimestamp'

## external-ip-ingress: Get external IP for Ingress
external-ip-ingress:
	@echo "Getting External IP for Nginx Ingress..."
	@kubectl get svc ingress-nginx-controller -n ingress-nginx

## external-ip-gateway: Get external IP for Istio Gateway
external-ip-gateway:
	@echo "Getting External IP for Istio Gateway..."
	@kubectl get svc istio-ingressgateway -n istio-system

## clean: Clean all resources including namespace
clean:
	@echo "WARNING: This will delete everything including the namespace!"
	@read -p "Are you sure? (yes/no): " confirm; \
	if [ "$$confirm" = "yes" ]; then \
		helm uninstall $(RELEASE_NAME) -n $(NAMESPACE) --ignore-not-found || true; \
		kubectl delete namespace $(NAMESPACE) --ignore-not-found; \
		echo "Clean completed!"; \
	else \
		echo "Clean cancelled."; \
	fi

## helm-lint: Lint Helm charts
helm-lint:
	@echo "Linting Helm charts..."
	@helm lint ./helm-charts

## helm-template: Show generated Kubernetes manifests
helm-template:
	@helm template $(RELEASE_NAME) ./helm-charts \
		-f ./helm-charts/values-production-ingress.yaml \
		--namespace $(NAMESPACE)

## install-deps: Install required dependencies (kubectl, helm)
install-deps:
	@echo "Installing dependencies..."
	@command -v kubectl >/dev/null 2>&1 || { echo "kubectl not found. Installing..."; brew install kubectl; }
	@command -v helm >/dev/null 2>&1 || { echo "helm not found. Installing..."; brew install helm; }
	@echo "Dependencies installed!"

## check: Check cluster connection and prerequisites
check:
	@echo "=== Checking Prerequisites ==="
	@command -v kubectl >/dev/null 2>&1 && echo "✓ kubectl installed" || echo "✗ kubectl NOT installed"
	@command -v helm >/dev/null 2>&1 && echo "✓ helm installed" || echo "✗ helm NOT installed"
	@command -v docker >/dev/null 2>&1 && echo "✓ docker installed" || echo "✗ docker NOT installed"
	@echo ""
	@echo "=== Cluster Connection ==="
	@kubectl cluster-info || echo "✗ Cannot connect to cluster"
	@echo ""
	@echo "=== Current Context ==="
	@kubectl config current-context

# Default target
.DEFAULT_GOAL := help

