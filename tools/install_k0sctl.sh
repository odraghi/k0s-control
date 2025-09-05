#!/bin/bash

wget https://github.com/k0sproject/k0sctl/releases/download/v0.25.1/k0sctl-linux-amd64 -O /usr/local/bin/k0sctl
chmod a+x /usr/local/bin/k0sctl
k0sctl completion > /etc/bash_completion.d/k0sctl


k0sctl help
echo "------"
k0sctl version
