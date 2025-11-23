# Kubernetes Deploy (Stockflow)

## Pré-requisitos
- kubectl apontando para o cluster desejado.
- Permissão para criar namespaces e secrets.

## Configurar secrets
1. Copie o exemplo: `cp secrets/secrets.example.yaml secrets/secrets.yaml`
2. Preencha os valores reais em `secrets/secrets.yaml` (stockflow e graylog).  
3. O arquivo real é ignorado pelo git (`.gitignore`); mantenha-o fora do versionamento.

## Como aplicar
```sh
chmod +x deploy.sh
./deploy.sh
```
O script cria os namespaces `stockflow`, `graylog` e `logging`, aplica os secrets e depois todos os manifests (consul, mongo, postgres, rabbitmq, axon, keycloak, gateway, stockflow, ocrapi, logs/graylog e fluent-bit).
