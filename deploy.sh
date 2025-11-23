#!/usr/bin/env bash
set -euo pipefail

if [ ! -f secrets/secrets.yaml ]; then
  echo "Arquivo secrets/secrets.yaml não encontrado. Copie secrets/secrets.example.yaml e preencha os valores." >&2
  exit 1
fi

kubectl create namespace stockflow --dry-run=client -o yaml | kubectl apply -f -
kubectl create namespace graylog --dry-run=client -o yaml | kubectl apply -f -
kubectl create namespace logging --dry-run=client -o yaml | kubectl apply -f -

kubectl apply -f secrets/secrets.yaml
kubectl apply -f consul/
kubectl apply -f mongodb/
kubectl apply -f postgresql/
kubectl apply -f rabbitmq/
kubectl apply -f axon/
kubectl apply -f keycloak/
kubectl apply -f gateway/
kubectl apply -f stockflow/
kubectl apply -f ocrapi/

kubectl apply -f logs/
kubectl apply -f fluent-bit/
