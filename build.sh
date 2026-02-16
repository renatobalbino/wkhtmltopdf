#!/bin/bash

# Exit on error
set -e

echo "--- wkhtmltopdf Docker Build Script ---"

IMAGE_NAME=${IMAGE_NAME:-wkhtmltopdf}
DOCKER_USER=${DOCKER_USER:-renatobalbino}

# Prompt for tag
read -p "Digite a tag da imagem [latest]: " IMAGE_TAG
IMAGE_TAG=${IMAGE_TAG:-latest}

FULL_IMAGE_NAME="${IMAGE_NAME}:${IMAGE_TAG}"
REMOTE_TAG="${DOCKER_USER}/${IMAGE_NAME}:${IMAGE_TAG}"

echo ">> Fazendo o build da imagem: ${FULL_IMAGE_NAME}..."
docker build -t "${FULL_IMAGE_NAME}" .
echo ">> Build concluído com sucesso!"

echo ">> Tagging imagem como ${REMOTE_TAG}..."
docker tag "${FULL_IMAGE_NAME}" "${REMOTE_TAG}"
echo ">> Tagging concluído!"

echo ">> Enviando para o Docker Hub..."
docker push "${REMOTE_TAG}"
echo ">> Upload concluído!"

echo "--- Fim ---"
