apt-get install -y iputils-ping
apt-get install telnet
apt-get update
netstat -an

# Node

# PV

# PVC

# Deployment
kubectl get deploy
kubectl describe deploy/
kubectl logs deploy/

# Service
kubectl get svc
kubectl describe svc/
kubectl logs svc/

# Pod
kubectl get pod
kubectl describe pod/
kubectl logs pod/

#  Connect
timeout $TIMEOUT_SECONDS bash -c "</dev/tcp/${HOST}/${PORT}"