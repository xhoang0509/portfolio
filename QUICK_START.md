# ⚡ Quick Start - Deploy Portfolio lên Kubernetes

## 🚀 Cách Deploy nhanh nhất

### Option 1: Sử dụng script tự động (Khuyến nghị)

```bash
# Deploy với Kubernetes Ingress (đơn giản hơn)
chmod +x deploy.sh
./deploy.sh ingress

# Hoặc deploy với Istio Gateway
./deploy.sh gateway
```

### Option 2: Deploy thủ công với Helm

**Với Kubernetes Ingress:**
```bash
# 1. Tạo namespace
kubectl create namespace portfolio

# 2. Deploy app
helm upgrade --install portfolio ./helm-charts \
  -f ./helm-charts/values-production-ingress.yaml \
  --namespace portfolio \
  --create-namespace

# 3. Deploy ingress
kubectl apply -f k8s/ingress-with-ssl.yaml -n portfolio

# 4. Lấy External IP
kubectl get svc ingress-nginx-controller -n ingress-nginx
```

**Với Istio Gateway:**
```bash
# 1. Tạo namespace
kubectl create namespace portfolio

# 2. Deploy Gateway
kubectl apply -f k8s/gateway.yaml

# 3. Deploy app
helm upgrade --install portfolio ./helm-charts \
  -f ./helm-charts/values-production.yaml \
  --namespace portfolio \
  --create-namespace

# 4. Lấy External IP
kubectl get svc istio-ingressgateway -n istio-system
```

## 🌐 Cấu hình DNS

Sau khi deploy, lấy `EXTERNAL-IP` và cấu hình DNS:

```
Type: A
Host: @ hoặc xhoang.io.vn
Value: <EXTERNAL-IP>
TTL: 3600
```

## ✅ Kiểm tra

```bash
# Xem pods
kubectl get pods -n portfolio

# Xem logs
kubectl logs -f deployment/portfolio -n portfolio

# Test local (port-forward)
kubectl port-forward svc/portfolio 8080:80 -n portfolio
# Mở: http://localhost:8080

# Test domain
curl -I http://xhoang.io.vn
```

## 🔄 Update ứng dụng

```bash
# Update image version
helm upgrade portfolio ./helm-charts \
  -f ./helm-charts/values-production-ingress.yaml \
  --set image.tag=1.0.3 \
  --namespace portfolio
```

## 🗑️ Xóa deployment

```bash
# Xóa helm release
helm uninstall portfolio -n portfolio

# Xóa namespace
kubectl delete namespace portfolio
```

## 📚 Chi tiết đầy đủ

Xem file [DEPLOYMENT_GUIDE.md](./DEPLOYMENT_GUIDE.md) cho hướng dẫn chi tiết và troubleshooting.

---

## 📋 Checklist

- [ ] Đã kết nối với Kubernetes cluster
- [ ] Đã cài đặt kubectl và helm
- [ ] Đã cài đặt Nginx Ingress hoặc Istio
- [ ] Đã chạy script deploy hoặc helm install
- [ ] Đã lấy External IP
- [ ] Đã cấu hình DNS A record
- [ ] Đã test kết nối

**Chúc bạn deploy thành công! 🎉**

