helm template immich-app oci://ghcr.io/immich-app/immich-charts/immich \
  --version 0.10.1 \
  --namespace immich \
  --values immich-values.yaml \
  > immich-generated.yaml
