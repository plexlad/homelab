#! /usr/bin/env nix-shell
#! nix-shell -i bash -p kubernetes-helm kubectl

/usr/bin/env bash ./add_repos.sh

# did you forget to rename your files?
read -p "Did you rewrite and rename files (tailscale-operator.yaml, etc.)? (y/n)" -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]] then
  helm upgrade --install tailscale-operator tailscale/tailscale-operator \
    --namespace=tailscale \
    --create-namespace \
    --values=./helm/tailscale-operator.yaml
fi
