#!/usr/bin/env bash
# Installs minikube and kubectl, then starts a single-node cluster with the docker driver.
set -euo pipefail

curl -LO https://storage.googleapis.com/minikube/releases/latest/minikube_latest_amd64.deb
sudo dpkg -i minikube_latest_amd64.deb
rm -f minikube_latest_amd64.deb

sudo snap install kubectl --classic

minikube start --driver=docker --cpus=2 --memory=6144 --disk-size=40g --addons=ingress
kubectl get nodes
