#!/usr/bin/env bash
# Deploys the AWX Operator (pinned version) and then an AWX instance.
set -euo pipefail

AWX_OPERATOR_VERSION="2.19.0"
export NAMESPACE="ansible-awx"

git clone https://github.com/ansible/awx-operator.git
cd awx-operator
git checkout "${AWX_OPERATOR_VERSION}"

make deploy

# The default kube-rbac-proxy image could not be pulled, so it is switched to a mirror image.
kubectl -n "${NAMESPACE}" set image deployment/awx-operator-controller-manager \
  kube-rbac-proxy=quay.io/brancz/kube-rbac-proxy:v0.15.0

kubectl -n "${NAMESPACE}" rollout status deployment/awx-operator-controller-manager --timeout=300s

# Create the AWX instance
kubectl apply -n "${NAMESPACE}" -f ../awx-ubuntu.yml

echo "Waiting for the AWX pods (this can take several minutes)..."
kubectl -n "${NAMESPACE}" get pods -w
