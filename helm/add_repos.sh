#! /usr/bin/env nix-shell
#! nix-shell -i bash -p kubernetes-helm kubectl
# make sure nix is installed and kubectl configured!
helm repo add tailscale https://pkgs.tailscale.com/helmcharts
helm repo add immich https://immich-app.github.io/immich-charts
helm repo update
