
k0sctl kubeconfig > k0s-cluster.kubeconfig
export KUBECONFIG="${PWD}/k0s-cluster.kubeconfig"

# MetalLB
kubectl create namespace metallb-system
helm repo add metallb https://metallb.github.io/metallb
helm install metallb metallb/metallb -f airgap_helm_metallb-values.yaml  -n metallb-system
kubectl apply -f metallb-l2.yaml

# Ingress-nginx
kubectl create namespace ingress-nginx
helm repo add ingress-nginx https://kubernetes.github.io/ingress-nginx
helm install ingress-nginx ingress-nginx/ingress-nginx -f airgap_helm_ingress-values.yaml  -n ingress-nginx


