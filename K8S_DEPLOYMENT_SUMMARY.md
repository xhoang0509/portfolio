# 📦 Tổng Kết - Deploy Portfolio lên Kubernetes

## ✅ Files đã được tạo

Dưới đây là tất cả các files cần thiết để deploy ứng dụng portfolio lên Kubernetes:

### 📁 Helm Charts Configuration
```
helm-charts/
├── values-production.yaml           # Config cho Istio Gateway
└── values-production-ingress.yaml   # Config cho Kubernetes Ingress
```

### 📁 Kubernetes Manifests
```
k8s/
├── gateway.yaml                     # Istio Gateway config
├── ingress-with-ssl.yaml           # Kubernetes Ingress với SSL
├── ENV_CONFIG.example              # Environment config example
└── README.md                       # Hướng dẫn cho k8s manifests
```

### 📁 Scripts & Documentation
```
├── deploy.sh                       # Script deploy tự động
├── undeploy.sh                     # Script xóa deployment
├── Makefile                        # Makefile để quản lý deployment
├── DEPLOYMENT_GUIDE.md            # Hướng dẫn chi tiết đầy đủ
├── QUICK_START.md                 # Hướng dẫn nhanh
└── K8S_DEPLOYMENT_SUMMARY.md      # File này
```

---

## 🚀 Cách Deploy - 3 Options

### Option 1: Sử dụng Script (⭐ Khuyến nghị)

```bash
# Deploy với Kubernetes Ingress (đơn giản)
./deploy.sh ingress

# Hoặc deploy với Istio Gateway
./deploy.sh gateway
```

### Option 2: Sử dụng Makefile

```bash
# Xem tất cả commands
make help

# Deploy với Ingress
make deploy-ingress

# Deploy với Gateway
make deploy-gateway

# Xem status
make status

# Xem logs
make logs

# Port forward để test local
make port-forward
```

### Option 3: Deploy thủ công với Helm

```bash
# Với Kubernetes Ingress
helm upgrade --install portfolio ./helm-charts \
  -f ./helm-charts/values-production-ingress.yaml \
  --namespace portfolio \
  --create-namespace

kubectl apply -f k8s/ingress-with-ssl.yaml -n portfolio

# Với Istio Gateway
kubectl apply -f k8s/gateway.yaml

helm upgrade --install portfolio ./helm-charts \
  -f ./helm-charts/values-production.yaml \
  --namespace portfolio \
  --create-namespace
```

---

## 📊 Thông tin Deployment

| Thông số | Giá trị |
|----------|---------|
| **Domain** | xhoang.io.vn |
| **Docker Image** | xhoang0509/portfolio:1.0.2 |
| **Container Port** | 3000 |
| **Service Port** | 80 |
| **Namespace** | portfolio |
| **Min Replicas** | 2 |
| **Max Replicas** | 5 |

---

## 🔧 Các Commands Hữu Ích

### Kiểm tra deployment
```bash
# Xem tất cả resources
kubectl get all -n portfolio

# Xem pods
kubectl get pods -n portfolio

# Xem services
kubectl get svc -n portfolio

# Xem logs
kubectl logs -f deployment/portfolio -n portfolio

# Xem events
kubectl get events -n portfolio --sort-by='.lastTimestamp'
```

### Lấy External IP

**Với Kubernetes Ingress:**
```bash
kubectl get svc ingress-nginx-controller -n ingress-nginx
```

**Với Istio Gateway:**
```bash
kubectl get svc istio-ingressgateway -n istio-system
```

### Port Forward để test local
```bash
kubectl port-forward svc/portfolio 8080:80 -n portfolio
# Mở: http://localhost:8080
```

### Update image version
```bash
# Sử dụng Makefile
make update IMAGE_TAG=1.0.3

# Hoặc với Helm
helm upgrade portfolio ./helm-charts \
  -f ./helm-charts/values-production-ingress.yaml \
  --set image.tag=1.0.3 \
  --namespace portfolio
```

### Scale replicas
```bash
# Sử dụng Makefile
make scale
# Sau đó nhập số lượng replicas

# Hoặc với kubectl
kubectl scale deployment portfolio --replicas=3 -n portfolio
```

### Restart deployment
```bash
make restart
# Hoặc
kubectl rollout restart deployment/portfolio -n portfolio
```

---

## 🌐 Cấu hình DNS

Sau khi deploy, bạn cần cấu hình DNS:

1. **Lấy External IP:**
   ```bash
   # Với Ingress
   kubectl get svc ingress-nginx-controller -n ingress-nginx
   
   # Với Gateway
   kubectl get svc istio-ingressgateway -n istio-system
   ```

2. **Thêm DNS A Record:**
   ```
   Type: A
   Host: @ (hoặc xhoang.io.vn)
   Value: <EXTERNAL-IP>
   TTL: 3600
   ```

3. **Kiểm tra DNS:**
   ```bash
   nslookup xhoang.io.vn
   dig xhoang.io.vn
   curl -I http://xhoang.io.vn
   ```

---

## 🔐 SSL/TLS Configuration

### Option 1: Tạo SSL Secret từ certificate có sẵn

```bash
# Với Istio Gateway (trong istio-system namespace)
kubectl create secret tls xhoang-io-vn-tls \
  --cert=xhoang.io.vn.crt \
  --key=xhoang.io.vn.key \
  -n istio-system

# Với Kubernetes Ingress (trong portfolio namespace)
kubectl create secret tls xhoang-io-vn-tls \
  --cert=xhoang.io.vn.crt \
  --key=xhoang.io.vn.key \
  -n portfolio
```

### Option 2: Sử dụng Let's Encrypt với cert-manager

```bash
# 1. Cài đặt cert-manager
kubectl apply -f https://github.com/cert-manager/cert-manager/releases/download/v1.13.0/cert-manager.yaml

# 2. Tạo ClusterIssuer
kubectl apply -f - <<EOF
apiVersion: cert-manager.io/v1
kind: ClusterIssuer
metadata:
  name: letsencrypt-prod
spec:
  acme:
    server: https://acme-v02.api.letsencrypt.org/directory
    email: your-email@example.com
    privateKeySecretRef:
      name: letsencrypt-prod
    solvers:
    - http01:
        ingress:
          class: nginx
EOF

# 3. Certificate sẽ tự động được tạo khi deploy Ingress
```

---

## 🧪 Testing

### Test local với port-forward
```bash
kubectl port-forward svc/portfolio 8080:80 -n portfolio
# Mở browser: http://localhost:8080
```

### Test domain
```bash
# HTTP
curl -I http://xhoang.io.vn

# HTTPS
curl -I https://xhoang.io.vn

# Test SSL certificate
openssl s_client -connect xhoang.io.vn:443 -servername xhoang.io.vn
```

---

## 🗑️ Uninstall

### Sử dụng Script
```bash
./undeploy.sh ingress
# hoặc
./undeploy.sh gateway
```

### Sử dụng Makefile
```bash
make undeploy-ingress
# hoặc
make undeploy-gateway

# Xóa hoàn toàn (bao gồm namespace)
make clean
```

### Manual uninstall
```bash
# Xóa Helm release
helm uninstall portfolio -n portfolio

# Xóa Ingress/Gateway
kubectl delete -f k8s/ingress-with-ssl.yaml -n portfolio
kubectl delete -f k8s/gateway.yaml

# Xóa namespace
kubectl delete namespace portfolio
```

---

## 📚 Documentation

- **[QUICK_START.md](./QUICK_START.md)** - Hướng dẫn deploy nhanh
- **[DEPLOYMENT_GUIDE.md](./DEPLOYMENT_GUIDE.md)** - Hướng dẫn chi tiết đầy đủ
- **[k8s/README.md](./k8s/README.md)** - Hướng dẫn về Kubernetes manifests
- **[EMAILJS_SETUP.md](./EMAILJS_SETUP.md)** - Setup EmailJS cho contact form

---

## ✅ Checklist Deploy

- [ ] ✅ Kết nối với Kubernetes cluster
- [ ] ✅ Cài đặt kubectl và helm
- [ ] ✅ Cài đặt Nginx Ingress Controller hoặc Istio
- [ ] ✅ Pull Docker image: `docker pull xhoang0509/portfolio:1.0.2`
- [ ] ✅ Chạy deploy script: `./deploy.sh ingress`
- [ ] ✅ Lấy External IP
- [ ] ✅ Cấu hình DNS A record
- [ ] ✅ Đợi DNS propagation (5-30 phút)
- [ ] ✅ Tạo SSL certificate secret (nếu có)
- [ ] ✅ Test: `curl -I http://xhoang.io.vn`
- [ ] ✅ Kiểm tra pods đang chạy: `kubectl get pods -n portfolio`
- [ ] ✅ Kiểm tra logs: `kubectl logs -f deployment/portfolio -n portfolio`

---

## 🎯 Recommended Approach

Để deploy đơn giản và nhanh nhất:

1. **Sử dụng Kubernetes Ingress** (không cần Istio)
2. **Sử dụng script deploy**: `./deploy.sh ingress`
3. **Sử dụng Let's Encrypt** cho SSL miễn phí
4. **Sử dụng Makefile** để quản lý: `make help`

```bash
# Deploy trong 1 command
./deploy.sh ingress

# Xem status
make status

# Test local
make port-forward

# Xem logs
make logs
```

---

## ❓ Troubleshooting

Nếu gặp vấn đề, xem chi tiết trong [DEPLOYMENT_GUIDE.md](./DEPLOYMENT_GUIDE.md) phần Troubleshooting.

### Quick checks:
```bash
# Kiểm tra pods
kubectl get pods -n portfolio

# Xem logs
kubectl logs -f deployment/portfolio -n portfolio

# Xem events
kubectl get events -n portfolio --sort-by='.lastTimestamp'

# Describe deployment
kubectl describe deployment portfolio -n portfolio
```

---

## 📞 Support

Nếu cần hỗ trợ:
1. Kiểm tra [DEPLOYMENT_GUIDE.md](./DEPLOYMENT_GUIDE.md)
2. Xem logs: `make logs`
3. Kiểm tra events: `make events`
4. Port-forward để test local: `make port-forward`

---

**🎉 Chúc bạn deploy thành công!**

*Domain: https://xhoang.io.vn*

