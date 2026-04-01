# Basic Commands

Create cluster

`kind create cluster --name <cluster-name>`


See all clusters running

`kind get clusters`

Gets information of all nodes in the cluster

`kubectl get nodes`


Gets services

`kubectl get services`


Create some resource in Kubernetes

`kubectl create <>`



Create a deployment


`kubectl create deployment <name of deployment> --image=<image>`



Get Deplyments

`kubectl get deployment`



`kubectl edit deployment <name>`
## Architecture

Pods and Deployments. Apparently, you are rarely interacting with pods, you mainly interact with deployments which is another abstraction layer. 

Deployments have the blueprints for creating the pods which is name and iamge to use. 

ANother layer which is automatically managed are the replicasets.

pod naems = `<name of deplyment>-<replicasetid>-<podid>`

## Terminalogy

Service - 
ClusterIp - Stable internal virtual ip address that provides a conssitent communcation between differnt serveices and pods within the same kube cluster (a type of Service)
Namespace - 
ReplicaSet - 


## ARCH

chain of cration :
deployment -> replicaseet -> pod -> container

Kubernetes creates a chain of resources:

Deployment
   ↓
ReplicaSet
   ↓
Pod
   ↓
Container

So your command actually results in something like this:

Deployment: nginx-depl
ReplicaSet: nginx-depl-7bf6f7597f
Pod: nginx-depl-7bf6f7597f-m7ms7
Container: nginx


Replicaset objects lie on the control plane

the deplyments are config objects that kub uses to manage the pods

Deployment managers a replicaset and the replicast manages the pods, and the pods are abstractions of containers.


The replicaset controller always checks that a number fo pods are being run


Everythig beklow deplyment is amangerd= by kubernetes