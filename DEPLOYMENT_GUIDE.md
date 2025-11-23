# 🚀 Hướng dẫn Deploy Portfolio lên Kubernetes

## 📋 Thông tin

- **Domain**: xhoang.io.vn
- **Docker Image**: xhoang0509/portfolio:1.0.2
- **Container Port**: 3000
- **Service Port**: 80

## ⚙️ Yêu cầu trước khi deploy

### 1. Cài đặt Helm (nếu chưa có)
```bash
# MacOS
brew install helm

# Linux
curl https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash

# Kiểm tra version
helm version
```

### 2. Kiểm tra kết nối với Kubernetes cluster
```bash
kubectl cluster-info
kubectl get nodes
```

### 3. Kiểm tra namespace (tạo nếu chưa có)
```bash
# Tạo namespace cho portfolio
kubectl create namespace portfolio

# Hoặc sử dụng namespace mặc định
kubectl config set-context --current --namespace=default
```

## 🎯 Option 1: Deploy với Istio Gateway (Khuyến nghị)

### Bước 1: Đảm bảo Istio đã được cài đặt
```bash
# Kiểm tra Istio
kubectl get pods -n istio-system

# Nếu chưa có, cài đặt Istio
istioctl install --set profile=default -y
```

### Bước 2: Tạo SSL Certificate Secret (nếu có SSL)
```bash
# Tạo TLS secret từ certificate files
kubectl create secret tls xhoang-io-vn-tls \
  --cert=path/to/tls.crt \
  --key=path/to/tls.key \
  -n istio-system
```

Hoặc nếu dùng cert-manager với Let's Encrypt:
```bash
# Cài đặt cert-manager
kubectl apply -f https://github.com/cert-manager/cert-manager/releases/download/v1.13.0/cert-manager.yaml

# Tạo ClusterIssuer
kubectl apply -f - <<EOF
apiVersion: cert-manager.io/v1
kind: ClusterIssuer
metadata:
  name: letsencrypt-prod
spec:
  acme:
    server: https://acme-v02.api.letsencrypt.org/directory
    email: xhoang0509@gmail.com
    privateKeySecretRef:
      name: letsencrypt-prod
    solvers:
    - http01:
        ingress:
          class: istio
EOF
```

### Bước 3: Deploy Gateway
```bash
# Deploy Istio Gateway
kubectl apply -f k8s/gateway.yaml

# Kiểm tra Gateway
kubectl get gateway -n istio-system
```

### Bước 4: Deploy ứng dụng với Helm
```bash
# Từ thư mục gốc của project
cd /Users/crm-hoang.nguyen3/xhoang/portfolio

# Deploy với values production
helm install portfolio ./helm-charts \
  -f ./helm-charts/values-production.yaml \
  --namespace portfolio \
  --create-namespace

# Hoặc upgrade nếu đã tồn tại
helm upgrade --install portfolio ./helm-charts \
  -f ./helm-charts/values-production.yaml \
  --namespace portfolio \
  --create-namespace
```

### Bước 5: Kiểm tra deployment
```bash
# Xem status của helm release
helm status portfolio -n portfolio

# Xem pods
kubectl get pods -n portfolio

# Xem service
kubectl get svc -n portfolio

# Xem VirtualService
kubectl get virtualservice -n portfolio

# Xem logs
kubectl logs -f deployment/portfolio -n portfolio
```

## 🎯 Option 2: Deploy với Kubernetes Ingress (Đơn giản hơn)

### Bước 1: Cài đặt Nginx Ingress Controller (nếu chưa có)
```bash
# Cài đặt Nginx Ingress Controller
kubectl apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/controller-v1.9.4/deploy/static/provider/cloud/deploy.yaml

# Kiểm tra
kubectl get pods -n ingress-nginx
kubectl get svc -n ingress-nginx
```

### Bước 2: Tạo SSL Certificate Secret (nếu có)
```bash
# Tạo TLS secret
kubectl create secret tls xhoang-io-vn-tls \
  --cert=path/to/tls.crt \
  --key=path/to/tls.key \
  -n portfolio
```

### Bước 3: Deploy ứng dụng với Helm
```bash
# Deploy với values ingress
helm upgrade --install portfolio ./helm-charts \
  -f ./helm-charts/values-production-ingress.yaml \
  --namespace portfolio \
  --create-namespace
```

### Bước 4: Deploy Ingress với SSL
```bash
# Deploy Ingress
kubectl apply -f k8s/ingress-with-ssl.yaml -n portfolio

# Kiểm tra Ingress
kubectl get ingress -n portfolio
kubectl describe ingress portfolio-ingress -n portfolio
```

## 🌐 Cấu hình DNS

### Lấy External IP của Load Balancer

**Với Istio Gateway:**
```bash
kubectl get svc istio-ingressgateway -n istio-system
```

**Với Nginx Ingress:**
```bash
kubectl get svc ingress-nginx-controller -n ingress-nginx
```

### Cấu hình DNS Record

Thêm A record hoặc CNAME vào DNS provider của bạn:

```
Type: A
Host: @ (hoặc xhoang.io.vn)
Value: <EXTERNAL_IP_FROM_ABOVE>
TTL: 3600
```

### Kiểm tra DNS đã propagate
```bash
# Kiểm tra DNS resolution
nslookup xhoang.io.vn
dig xhoang.io.vn

# Test với curl
curl -I http://xhoang.io.vn
```

## 🔍 Troubleshooting

### 1. Pods không start
```bash
# Xem logs
kubectl logs -f deployment/portfolio -n portfolio

# Xem events
kubectl get events -n portfolio --sort-by='.lastTimestamp'

# Describe pod
kubectl describe pod <pod-name> -n portfolio
```

### 2. Không pull được image
```bash
# Verify image exists
docker pull xhoang0509/portfolio:1.0.2

# Nếu image là private, tạo imagePullSecret
kubectl create secret docker-registry regcred \
  --docker-server=https://index.docker.io/v1/ \
  --docker-username=<your-username> \
  --docker-password=<your-password> \
  --docker-email=<your-email> \
  -n portfolio

# Sau đó update values file với:
# imagePullSecrets:
#   - name: regcred
```

### 3. Service không accessible
```bash
# Port forward để test trực tiếp
kubectl port-forward svc/portfolio 8080:80 -n portfolio

# Mở browser: http://localhost:8080

# Kiểm tra endpoints
kubectl get endpoints -n portfolio
```

### 4. SSL/TLS issues
```bash
# Kiểm tra certificate
kubectl get certificate -n portfolio
kubectl describe certificate xhoang-io-vn-tls -n portfolio

# Xem cert-manager logs (nếu dùng)
kubectl logs -n cert-manager deployment/cert-manager
```

## 📊 Monitoring và Scaling

### Xem metrics
```bash
# Xem resource usage
kubectl top pods -n portfolio
kubectl top nodes

# Xem HPA status
kubectl get hpa -n portfolio
```

### Manual scaling
```bash
# Scale replicas
kubectl scale deployment portfolio --replicas=3 -n portfolio

# Hoặc dùng Helm
helm upgrade portfolio ./helm-charts \
  -f ./helm-charts/values-production.yaml \
  --set replicaCount=3 \
  --namespace portfolio
```

## 🔄 Update ứng dụng

### Update image version
```bash
# Option 1: Update values file và upgrade
# Edit values-production.yaml: tag: "1.0.3"
helm upgrade portfolio ./helm-charts \
  -f ./helm-charts/values-production.yaml \
  --namespace portfolio

# Option 2: Override từ command line
helm upgrade portfolio ./helm-charts \
  -f ./helm-charts/values-production.yaml \
  --set image.tag=1.0.3 \
  --namespace portfolio

# Rolling restart
kubectl rollout restart deployment/portfolio -n portfolio

# Xem rollout status
kubectl rollout status deployment/portfolio -n portfolio
```

## 🗑️ Uninstall

```bash
# Xóa helm release
helm uninstall portfolio -n portfolio

# Xóa Gateway (nếu dùng Istio)
kubectl delete -f k8s/gateway.yaml

# Xóa namespace
kubectl delete namespace portfolio
```

## 📝 Useful Commands

```bash
# Xem tất cả resources
kubectl get all -n portfolio

# Describe deployment
kubectl describe deployment portfolio -n portfolio

# Xem logs real-time
kubectl logs -f -l app=portfolio -n portfolio

# Exec vào container
kubectl exec -it deployment/portfolio -n portfolio -- /bin/sh

# Xem helm history
helm history portfolio -n portfolio

# Rollback về version trước
helm rollback portfolio <revision> -n portfolio
```

## 🔐 Security Best Practices

1. **Sử dụng HTTPS**: Luôn enable SSL/TLS cho production
2. **Resource Limits**: Set CPU và Memory limits
3. **Health Checks**: Enable liveness và readiness probes
4. **Network Policies**: Giới hạn traffic giữa các pods
5. **Secrets Management**: Không hard-code secrets trong values files
6. **RBAC**: Sử dụng ServiceAccount với quyền tối thiểu
7. **Image Scanning**: Scan Docker images cho vulnerabilities

## 📚 Resources

- [Helm Documentation](https://helm.sh/docs/)
- [Kubernetes Documentation](https://kubernetes.io/docs/)
- [Istio Documentation](https://istio.io/latest/docs/)
- [Nginx Ingress Documentation](https://kubernetes.github.io/ingress-nginx/)
- [Cert Manager Documentation](https://cert-manager.io/docs/)

---

**Chúc bạn deploy thành công! 🎉**

Nếu gặp vấn đề, hãy kiểm tra logs và events để troubleshoot.

