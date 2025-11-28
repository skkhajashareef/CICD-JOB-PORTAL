# Kubernetes Manifests

Deploys the Job Portal stack (frontend, backend, MySQL) onto any Kubernetes cluster.

## Files

- `frontend-deployment.yaml`, `frontend-service.yaml`
- `backend-deployment.yaml`, `backend-service.yaml`, `backend-hpa.yaml`
- `mysql-deployment.yaml`, `mysql-service.yaml`
- `mysql-pvc.yaml`, `resume-pvc.yaml`
- `configmap.yaml`

## Secrets

```
kubectl create secret generic jobportal-secrets \
  --from-literal=db-username=jobuser \
  --from-literal=db-password=StrongPass123 \
  --from-literal=db-root-password=RootPass123 \
  --from-literal=jwt-secret=$(openssl rand -hex 32)
```

## Deploy

```
kubectl apply -f mysql-pvc.yaml
kubectl apply -f resume-pvc.yaml
kubectl apply -f configmap.yaml
kubectl apply -f mysql-deployment.yaml
kubectl apply -f mysql-service.yaml
kubectl apply -f backend-deployment.yaml
kubectl apply -f backend-service.yaml
kubectl apply -f backend-hpa.yaml
kubectl apply -f frontend-deployment.yaml
kubectl apply -f frontend-service.yaml
```

Expose NodePort 30080 via your ingress/LB.


