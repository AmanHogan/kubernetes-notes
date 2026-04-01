# PV & PVC — When to create what

| Storage type | Create PV? | Create PVC? |
|---|---|---|
| hostPath (Minikube VM) | Yes, manually | Yes, manually |
| Mac host (`minikube mount`) | Yes, manually | Yes, manually |
| NFS | Yes, manually | Yes, manually |
| Cloud (dynamic StorageClass) | No — auto-created by provisioner | Yes, manually |
| StatefulSet + hostPath (Minikube VM) | Yes, manually | No — auto-created per replica |
| StatefulSet + Mac host (`minikube mount`) | Yes, manually | No — auto-created per replica |
| StatefulSet + NFS | Yes, manually | No — auto-created per replica |
| StatefulSet + Cloud (dynamic StorageClass) | No — auto-created by provisioner | No — auto-created per replica |

## Key rules

- Pods **always** mount a PVC — never a PV directly.
- For hostPath / NFS: you create **both** PV and PVC manually.
- For cloud (dynamic): create a **PVC only** — the StorageClass provisioner creates the PV for you.
- For StatefulSets: `volumeClaimTemplates` auto-creates PVCs per replica, but PVs still need to exist (static) or be dynamically provisioned (StorageClass).
- Flow: **Storage backend → PV → PVC → Pod**

---

## Minikube vs real Kubernetes — StorageClass difference

| | Minikube | Real Kubernetes (bare metal / self-hosted) |
|---|---|---|
| Default StorageClass | Yes — `standard` (built-in) | No — must install one yourself (e.g. local-path-provisioner, NFS, Longhorn) |
| `volumeClaimTemplates` with no `storageClassName` | PVCs auto-bind, PVs auto-provisioned | PVCs stay `Pending` — nothing to provision them |
| Need to create PVs manually? | No (minikube provisioner handles it) | Yes, unless you set up a dynamic provisioner |

**In minikube:** A `volumeClaimTemplate` with no `storageClassName` just works — PVCs are auto-provisioned by the `standard` StorageClass.

**In a real cluster:** If there's no default StorageClass, PVCs will be stuck in `Pending`. You must either:
1. Create PVs manually that match the PVC (size, accessMode), or
2. Install a dynamic provisioner and set a default StorageClass, or
3. Explicitly set `storageClassName` in the `volumeClaimTemplate` to a StorageClass that exists.

Check what StorageClasses exist in any cluster:
```sh
kubectl get storageclass
# look for (default) next to the name — that's what PVCs use when storageClassName is omitted
```

---

## Real-world StorageClass examples

### AWS EBS
```yaml
apiVersion: storage.k8s.io/v1
kind: StorageClass
metadata:
  name: fast-ssd
  annotations:
    storageclass.kubernetes.io/is-default-class: "true"  # makes it the default
provisioner: ebs.csi.aws.com  # AWS EBS CSI driver
parameters:
  type: gp3        # gp2, gp3, io1, io2
  encrypted: "true"
reclaimPolicy: Retain      # Delete or Retain (what happens to PV when PVC is deleted)
volumeBindingMode: WaitForFirstConsumer  # don't provision until a Pod is scheduled
allowVolumeExpansion: true
```

### GCP Persistent Disk
```yaml
apiVersion: storage.k8s.io/v1
kind: StorageClass
metadata:
  name: fast-ssd
provisioner: pd.csi.storage.gke.io
parameters:
  type: pd-ssd    # pd-standard, pd-ssd, pd-balanced
reclaimPolicy: Delete
volumeBindingMode: WaitForFirstConsumer
allowVolumeExpansion: true
```

### On-prem with NFS provisioner
```yaml
apiVersion: storage.k8s.io/v1
kind: StorageClass
metadata:
  name: nfs-storage
provisioner: cluster.local/nfs-client-provisioner  # name of the installed provisioner
parameters:
  archiveOnDelete: "false"
reclaimPolicy: Delete
```

### Key fields

| Field | Purpose |
|---|---|
| `provisioner` | Which plugin creates the actual storage (cloud driver, NFS, etc.) |
| `parameters` | Provider-specific options (disk type, encryption, etc.) |
| `reclaimPolicy: Retain` | PV stays after PVC is deleted — data survives |
| `reclaimPolicy: Delete` | PV and underlying storage deleted when PVC is deleted |
| `volumeBindingMode: WaitForFirstConsumer` | Avoids creating storage in the wrong availability zone before a Pod is scheduled |
| `allowVolumeExpansion: true` | Lets you resize PVCs after creation |

### Referencing a StorageClass from a StatefulSet
```yaml
volumeClaimTemplates:
- metadata:
    name: data
  spec:
    storageClassName: fast-ssd  # points to the StorageClass above
    accessModes: ["ReadWriteOnce"]
    resources:
      requests:
        storage: 10Gi
```

---

## Why use StorageClasses in production (vs manual PVs)

- **No manual PV management** — provisioner creates and deletes PVs automatically
- **Scales with StatefulSets** — scale from 2 to 10 replicas, 8 PVs are auto-provisioned
- **Self-service** — developers create PVCs without an admin pre-provisioning storage

Manual PVs are only used for pre-existing NAS/SAN, compliance requirements, or legacy on-prem setups without a dynamic provisioner.

**Real-world setup:**
```
Cloud (AWS/GCP/Azure) → install CSI driver → define StorageClass → just create PVCs
On-prem              → install Longhorn/Rook-Ceph/NFS provisioner → define StorageClass → just create PVCs
```

