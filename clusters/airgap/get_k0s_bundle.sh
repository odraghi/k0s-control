#!/bin/bash

## Config
BUNDLE_DIR=/data/k0s-airgap

# Default "v1.33.4+k0s.0"
VERSION=${1:-v1.33.4+k0s.0}


### Init
URLENCODE_VERSION=$(echo -n "${VERSION}" |jq -sRr @uri)
BUNDLE=k0s-airgap-bundle-${VERSION}-amd64

### Main
mkdir -p ${BUNDLE_DIR}
wget https://github.com/k0sproject/k0s/releases/download/${URLENCODE_VERSION}/${BUNDLE} -O ${BUNDLE_DIR}/${BUNDLE}

ls -ltrh ${BUNDLE_DIR}/*
