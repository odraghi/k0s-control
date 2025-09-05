#!/bin/bash

VERSION="v1.33.0"
wget https://dl.k8s.io/release/${VERSION}/bin/linux/amd64/kubectl -O /usr/local/bin/kubectl
chmod a+x /usr/local/bin/kubectl
kubectl completion bash > /etc/bash_completion.d/kubectl
kubectl version --client
