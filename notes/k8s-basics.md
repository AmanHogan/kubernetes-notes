## Kubernetes basics — concise notes

### Pods

Required top-level fields for a Pod manifest:
- `apiVersion`, `kind`, `metadata`, `spec`

Example Pod manifest (corrected):
```yaml
apiVersion: v1
kind: Pod
metadata:
    name: hello-pod
spec:
    containers:
        - name: app
            image: nginx:1.25
            ports:
                - containerPort: 80
```

Notes:
- Pods are ephemeral and not meant to be created directly for long-running workloads.
- Use higher-level controllers (Deployments, StatefulSets, DaemonSets) to manage pods, scaling and rolling updates.

### Deployments

Deployments manage ReplicaSets which in turn manage Pods. They provide declarative updates and scaling.

Example Deployment manifest:
```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
    name: hello-deploy
spec:
    replicas: 3
    selector:
        matchLabels:
            app: hello-app
    template:
        metadata:
            labels:
                app: hello-app
        spec:
            containers:
                - name: hello-container
                    image: nginx:1.25
                    ports:
                        - containerPort: 80
```

### Rollouts and updates

- Rolling updates are supported by Deployments, StatefulSets and DaemonSets (each has update strategies).
- Use rollouts to replace pods gradually and keep availability during updates.

Useful `kubectl` commands:
- `kubectl rollout status deployment/<name>` — watch the rollout progress
- `kubectl rollout history deployment/<name>` — view revision history
- `kubectl rollout undo deployment/<name>` — rollback to a previous revision

Shorthand and selectors:
- `rs` is short for ReplicaSet. You can request multiple resource types in one command: `kubectl get rs,pods`.
- Filter resources by label: `kubectl get pods -l app=hello` or `kubectl get all -l app=hello`.

### Services

Services expose Pods inside or outside the cluster. Common types: `ClusterIP`, `NodePort`, `LoadBalancer`.

Corrected Service example:
```yaml
apiVersion: v1
kind: Service
metadata:
    name: test-service
spec:
    type: ClusterIP
    selector:
        app: hello
    ports:
        - port: 80
            targetPort: 80
            protocol: TCP
```

### Quick tips
- Prefer Deployments for stateless services; use StatefulSets for stateful workloads that need stable identities and storage.
- Use labels and selectors consistently to connect Services, Deployments, and other resources.
- Debugging commands: `kubectl describe <resource> <name>`, `kubectl logs <pod>`, `kubectl get events`.
- Keep manifests small and focused; validate YAML with `kubectl apply --dry-run=client -f <file>` before applying.

---
Updated and cleaned up examples, fixed typos and YAML structure.

You are udpating a new image, then youre checking the revision history and then revertign if the testign fails

kubectl set image deployment/<name-deployment> <deployment-label>=<name of new image>
kubectl rollout history deployment/<name-of-deployment>
kubectl rollout undo deployment/<name-of-deployment> --to-revision=1


Pod disruption Budjet PDB
k8s api object that limits the numebr of down pods in a deployment. Meanign that it will try to keep ceratin amount of pods availble duiring a rolling update


All `rollout` deoes is allow you to monitor, and revert revisions. thinsg like `set image` actually do the uopdarint 


rediness and liveness probe
parts of the -container in a deplotment tha tallow tou to detect ud a conraainer is dead. THis way you can deltet epods or check if pods. tehy are slightly smarrter thatn kuberentes default beghavrior. you can actually peridosically check paths



Horizonatal pod autoscaler
allows you to automatically scale the noumber of pods in the replica set or stateful set based ont eh obsreved cpu and memory utilization or customer metrics



# namespace.yaml
apiVersion: v1
kind: Namespace
metadata:
  name: my-namespace
  labels:
    env: dev