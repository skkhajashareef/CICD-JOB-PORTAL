#!/bin/bash
set -euo pipefail

NAMESPACE=${1:-job-portal}

kubectl create namespace "${NAMESPACE}" --dry-run=client -o yaml | kubectl apply -f -

apply () {
  kubectl apply -n "${NAMESPACE}" -f "$1"
}

apply mysql-pvc.yaml
apply resume-pvc.yaml
apply configmap.yaml
apply mysql-deployment.yaml
apply mysql-service.yaml
apply backend-deployment.yaml
apply backend-service.yaml
apply backend-hpa.yaml
apply frontend-deployment.yaml
apply frontend-service.yaml

echo "Deployment triggered in namespace ${NAMESPACE}."


