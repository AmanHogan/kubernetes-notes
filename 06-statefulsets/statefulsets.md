### Staeful Sets
needed for staeful applications. need a way to keep state.


stateless applciations dont keep record of staete.


nodejs app -> mongodb



staeakless applciation are deployed using deployments 


stateful applications are deployed using staeful sets

both manage pods based on a specfication and reolication of pods




reoplicating staeful application are difficuly

with stateless applciations the deployments create teh pods with random hases and you usally ahve a service that perfomrs load balacning if the applications



statfeul are not deleted in any order. teh replica pods in sateful are not identitcall. thet are given a uniqe idenity with sticky dientity.
when a pod dies, it comes back with the same identity.

issue is you might end up with data incistsency when replciating dbs. so we have a master pod and then have slave pods. the slave pods can only read and the master pod can wriute and read. each pod isnst using the sam ephyscal storeage. they are usign replcias of teh the staorage. they ahve to continously syncrhinize the data 


when a new slave joins, it clones the data from teh previous pod. 


you need to confuigrure persistent volumes to stateful sets. so that if a pod dies, the perseitent data is still there

the pv should be confugrued with teh data and pod state. so when a pod dies it jusrt reattaches 


each pod gets its own dns name. podman-0.scv1. so when it restrats, the ip will chagne but its identity will remain the same




### PVC and PV

we need a way for sdata to persistemt even after restarts of pods. ebcause what happens when a pod dies and then spins up on a new node. it still needs to have access to 
the volume

1. staoge shoudlent depends on the pod lifecylt
2. sotage shoudl eb availbe on all nodes
3. sotrage needs to survuve if a cluster crashes


persistent volume is a resoruce cerated from a yaml file. it needs to take teh actual storeafes from teh phsycaol node or cloud storage. 

command lets you sshg to where the data is stored: `amanhogan@Amans-MacBook-Air k8s-skillup % minikube ssh -- sudo ls -la /data`



you can have a pvc, one for each pod in astateful set
pod-0 -> pvc data-db-0 -> own storage



or you can have one shared pvc among pods using a dedicated pvc foir somehtignb deployed

headless service:
clusterip set to none. 
this creates dns records for each individial pod



generally one to one relationship between pvcs and pv