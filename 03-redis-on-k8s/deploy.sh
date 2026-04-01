
# Start minikube cluster with Docker driver
minikube start --driver=docker
eval $(minikube docker-env)

# Vars
PROJECT_DIR="/Users/amanhogan/dev/kubernetes/redis-java/redis-java"
REDIS_SERVICE_YAML="/Users/amanhogan/dev/kubernetes/cluster-infra/k8s/redis-java/service.yaml"
REDIS_DEPLOYMENT="/Users/amanhogan/dev/kubernetes/cluster-infra/k8s/redis-java/deployment.yaml"

# Build dokcer image for Redis server
docker build -t redis-server:latest $PROJECT_DIR

# Apply Kubernetes
kubectl apply -f $REDIS_DEPLOYMENT
kubectl apply -f $REDIS_SERVICE_YAML


#echo -e "*1\r\n$4\r\nPING\r\n" | nc 192.168.49.2 30079