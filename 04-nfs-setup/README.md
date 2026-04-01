# hostPath Storage Setup — Minikube

Practice dynamic storage provisioning using minikube's built-in hostPath provisioner. No external servers needed — works on Apple Silicon.

**How it works:**
```
Pod → PVC → PV (auto-created by minikube-hostpath provisioner) → /tmp/hostpath-provisioner/ on minikube VM
```

> **Note on NFS:** Running an NFS server on macOS and connecting minikube to it does NOT work with the Docker driver on Apple Silicon. The Docker bridge network cannot reach macOS's NFS daemon. Use this hostPath approach instead.

---

## Prerequisites

- minikube running (Docker driver)

---

## Step 1 — Apply the custom StorageClass

The `test-storage-class.yaml` defines a StorageClass called `my-custom-class` backed by minikube's built-in hostPath provisioner.

```sh
kubectl apply -f test-storage-class.yaml

# Verify it exists
kubectl get storageclass my-custom-class
```

---

## Step 2 — Apply your StatefulSet

```sh
kubectl apply -f test-replica-set.yaml

# PVCs should go Bound automatically
kubectl get pvc   # www-mystatefulset-0 and www-mystatefulset-1 should be Bound
kubectl get pods  # mystatefulset-0 and mystatefulset-1 should be Running
```

---

## Step 3 — Inspect where data lives

```sh
# See the actual path on the minikube VM
kubectl get pv -o yaml | grep path

# Browse the directories inside minikube
minikube ssh -- ls /tmp/hostpath-provisioner/default/
```

Each PVC gets its own subdirectory — one per replica.

---

## Cleanup

```sh
kubectl delete statefulset mystatefulset
kubectl delete svc myapp-svc
kubectl delete pvc --all
# PVs with reclaimPolicy: Retain will stay — delete manually if needed
kubectl delete pv --all
kubectl delete storageclass my-custom-class
```

---

## Files in this folder

| File | Purpose |
|---|---|
| `test-replica-set.yaml` | StatefulSet + headless Service using `my-custom-class` StorageClass |
| `test-storage-class.yaml` | Custom StorageClass using minikube's hostPath provisioner |