1. Create mongo db deployment
2. Since the deployment files will usaully get checked into a repository, we need to keep a secret.
3. We create a secret

WE go to terminal and enter:
`ceho -n 'username' | base64`

dXNlcm5hbWU=

same wiht password

GFzc3dvcmQ=

appluy secret to k8 cluster

you need the config mnap added to the cluser

add hte nngo db and th emongo db service


now we need to create an externeal service for mongo express as well



We need to create a exgernel service calle dload ballancer type


load balancer gassgins service external ip address

the nodeport is the port where the external external ip address will be opened. so now a port is opened on every nodes network interface tghat mathces that port and it will listen. then if t

cluster is private ip of the service.

laod balancer gives both externeal and private ip.


mongo-express-service   LoadBalancer   10.109.124.203   <pending>     8081:30000/TCP   8s
clk

in minikube we see pendign, but in actual kube wewill see and actual ip address


Nodeport is what it listens on extenrlaly
enpooints is where it goes to internally


you ahve to run minikube service mongo-express-service to 

`minikube service mongo-express-service`



if the pass and username are admin and pass, try this:
k rollout reestart deployment mongo-express
k rollout restart deployment mongodb