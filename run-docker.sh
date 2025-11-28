#!/bin/bash
set -euo pipefail

IMAGE_TAG=${1:-jobportal-backend:local}

echo "Building backend image ${IMAGE_TAG}..."
docker build -t "${IMAGE_TAG}" .

ENV_FILE=".env"
if [ ! -f "$ENV_FILE" ]; then
  ENV_FILE="env.example"
fi

echo "Starting backend container with ${ENV_FILE}..."
docker run -d --name jobportal-backend --rm \
  -p 8080:8080 \
  --env-file "${ENV_FILE}" \
  "${IMAGE_TAG}"

