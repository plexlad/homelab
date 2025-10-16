# Homelab Declarations

I use manifest files in order to make my homelab as reproducable as possible.

My kubernetes cluster I refer to as *Canti*. Like the robot in FLCL, my rig
helps keep my life together (until it's trying to kill me).

Hosts:
1. bigkahuna: A clunky old desktop that is currently my only host.
    - Intel(R) Core(TM) i7-2600 CPU @ 3.40GHz
    - 8 Cores
    - 24Gb of RAM
    - 128GB of storage (cluster storage until I configure NFS)

File structure:
- manifests/: Anything that is not declared in a folder (through kustomize
  for example) and declared through `kubectl apply -f manifests/...`
- kustomize/: Kustomize directories declared through `kubectl apply -k kustomize/...`
- helm/: 

## Scripts

Any file name ending with -ex should be modified accordingly (for secrets and
such). Folders may contain scripts (use chmod +x ... to run):

- helm/add_repos.sh: Installs the helm repos using a script! Still need to manually
    use the helm value yaml's.

## Useful commands

Some basic commands that I typically forget.

Stats and maintenance:
- lscpu
- lsblk
