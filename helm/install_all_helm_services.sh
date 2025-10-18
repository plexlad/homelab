#! /usr/bin/env nix-shell
#! nix-shell -i bash -p kubernetes-helm kubectl

/usr/bin/env bash ../manifests/setup-for-helm.sh
/usr/bin/env bash ./add_repos.sh

# make sure that you are configured!
read -p "Did you rewrite and rename files (tailscale-operator.yaml, etc.)? (y/n)" -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]] then
  helm upgrade --install tailscale-operator tailscale/tailscale-operator \
    --namespace=tailscale \
    --create-namespace \
    --values=./helm/tailscale-operator.yaml

  helm upgrade --install immich immich/immich \
    --namespace=immich \
    --create-namespace \
    --values=./helm/immich.yaml
fi
