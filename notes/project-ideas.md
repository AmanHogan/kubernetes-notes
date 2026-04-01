Thinking of an ngnix controller. This will connect to a spring java service and a react service. Effectively backend and frontend. TThe frontend service pod will connect to a react deployment pod and that pod will connect to a backend service which conncects to a javasproing development set. this will then connect to a sattful set that has a pg db running.

- Ngnix Ingress Controller
- Frontned Deployment 
- Frontend Service
- Backend Deployment
- Backend Service
- StatefulSet
- PgDB
- Storage Class


---


Will be using MetalLb and Ngnix Controller to be simulating as real world as possible.

Some background onto how MetalLb will work.
MetalLb will allocate Ips inside of the cluster and will not be reachable from my mac. 
What is EXTERNAL-IP?


### Prelimenary Isntructions


Start Minikube
`minikube start`


kubectl apply -f https://raw.githubusercontent.com/metallb/metallb/v0.14.9/config/manifests/metallb-native.yaml


kubectl wait --namespace metallb-system \
  --for=condition=ready pod \
  --selector=app=metallb \
  --timeout=90s


minikube ip
