#! /usr/bin/env nix-shell
#! nix-shell -i bash -p kubernetes-helm kubectl
kubectl apply -f ./manifests/nfs-storage.yaml

helm repo add cnpg https://cloudnative-pg.github.io/charts
helm repo update
helm upgrade --install cnpg \
  --namespace=cnpg-system \
  --create-namespace \
  cnpg/cloudnative-pg

kubectl apply -f ./manifests/immich-service.yaml
