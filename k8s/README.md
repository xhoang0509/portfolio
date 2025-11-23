# Kubernetes Manifests

Thư mục này chứa các Kubernetes manifest files cho deployment.

## Files

### gateway.yaml
- **Mục đích**: Istio Gateway configuration cho domain xhoang.io.vn
- **Sử dụng**: Khi deploy với Istio Gateway
- **Deploy**: `kubectl apply -f gateway.yaml`

### ingress-with-ssl.yaml
- **Mục đích**: Kubernetes Ingress configuration với SSL/TLS
- **Sử dụng**: Khi deploy với Kubernetes Ingress
- **Deploy**: `kubectl apply -f ingress-with-ssl.yaml -n portfolio`

## Cách sử dụng

### Option 1: Với Istio Gateway
```bash
# Deploy Gateway
kubectl apply -f gateway.yaml

# Tạo SSL Secret trong istio-system namespace
kubectl create secret tls xhoang-io-vn-tls \
  --cert=path/to/tls.crt \
  --key=path/to/tls.key \
  -n istio-system
```

### Option 2: Với Kubernetes Ingress
```bash
# Tạo SSL Secret trong portfolio namespace
kubectl create secret tls xhoang-io-vn-tls \
  --cert=path/to/tls.crt \
  --key=path/to/tls.key \
  -n portfolio

# Deploy Ingress
kubectl apply -f ingress-with-ssl.yaml -n portfolio
```

## SSL/TLS Certificate

### Sử dụng Let's Encrypt với cert-manager

1. Cài đặt cert-manager:
```bash
kubectl apply -f https://github.com/cert-manager/cert-manager/releases/download/v1.13.0/cert-manager.yaml
```

2. Tạo ClusterIssuer:
```bash
cat <<EOF | kubectl apply -f -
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
```

3. Certificate sẽ tự động được tạo khi Ingress được deploy.

### Sử dụng SSL Certificate có sẵn

Nếu bạn đã có SSL certificate, tạo secret:

```bash
# Với Istio Gateway
kubectl create secret tls xhoang-io-vn-tls \
  --cert=xhoang.io.vn.crt \
  --key=xhoang.io.vn.key \
  -n istio-system

# Với Kubernetes Ingress
kubectl create secret tls xhoang-io-vn-tls \
  --cert=xhoang.io.vn.crt \
  --key=xhoang.io.vn.key \
  -n portfolio
```

## Troubleshooting

### Kiểm tra Gateway
```bash
kubectl get gateway -n istio-system
kubectl describe gateway portfolio-gateway -n istio-system
```

### Kiểm tra Ingress
```bash
kubectl get ingress -n portfolio
kubectl describe ingress portfolio-ingress -n portfolio
```

### Kiểm tra Certificate
```bash
# Với cert-manager
kubectl get certificate -n portfolio
kubectl describe certificate xhoang-io-vn-tls -n portfolio

# Kiểm tra secret
kubectl get secret xhoang-io-vn-tls -n portfolio
```

### Test kết nối
```bash
# Test với curl
curl -I https://xhoang.io.vn

# Test SSL
openssl s_client -connect xhoang.io.vn:443 -servername xhoang.io.vn
```

