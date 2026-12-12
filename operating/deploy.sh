docker exec -it minikube bash
cd tmp
mkdir rabbitmq
mkdir db
cd db
mkdir user-service
mkdir api-gateway
mkdir mother-service
mkdir children-service
mkdir notification-service
mkdir system-service
mkdir medical-referenced-service
exit

cd k8s/rabbitmq
kubectl apply -f sc-rabbitmq.yaml
kubectl apply -f pv-rabbitmq.yaml
kubectl apply -f pvc-rabbitmq.yaml
kubectl apply -f rabbitmq.yaml
cd -
cd k8s/database/store-class
kubectl apply -f sc-api-gateway.yaml
kubectl apply -f sc-children-service.yaml
kubectl apply -f sc-medical-referenced-service.yaml
kubectl apply -f sc-mother-service.yaml
kubectl apply -f sc-notification-service.yaml
kubectl apply -f sc-system-service.yaml
kubectl apply -f sc-user-service.yaml
cd -
cd k8s/database/persistent-volume
kubectl apply -f pv-api-gateway.yaml
kubectl apply -f pv-children-service.yaml
kubectl apply -f pv-medical-referenced-service.yaml
kubectl apply -f pv-mother-service.yaml
kubectl apply -f pv-notification-service.yaml
kubectl apply -f pv-system-service.yaml
kubectl apply -f pv-user-service.yaml
cd -
cd k8s/database/persistent-volume-claim
kubectl apply -f pvc-api-gateway.yaml
kubectl apply -f pvc-children-service.yaml
kubectl apply -f pvc-medical-referenced-service.yaml
kubectl apply -f pvc-mother-service.yaml
kubectl apply -f pvc-notification-service.yaml
kubectl apply -f pvc-system-service.yaml
kubectl apply -f pvc-user-service.yaml
cd -
cd k8s/database
kubectl apply -f database-api-gateway.yaml
kubectl apply -f database-children-service.yaml
kubectl apply -f database-medical-referenced-service.yaml
kubectl apply -f database-mother-service.yaml
kubectl apply -f database-notification-service.yaml
kubectl apply -f database-system-service.yaml
kubectl apply -f database-user-service.yaml
cd -
cd k8s/app-service
kubectl apply -f gw.yaml
kubectl apply -f children-service.yaml
kubectl apply -f medical-referenced-service.yaml
kubectl apply -f mother-service.yaml
kubectl apply -f notification-service.yaml
kubectl apply -f system-service.yaml
kubectl apply -f user-service.yaml
cd -

kubectl delete deployments/api-gateway
kubectl delete deployments/children-service
kubectl delete deployments/medical-referenced-service
kubectl delete deployments/mother-service
kubectl delete deployments/notification-service
kubectl delete deployments/system-service
kubectl delete deployments/user-service

# Run in background, keep process running when end ssh session
chmod +x k8s/port-forward/port-forward-api-gateway.sh
nohup k8/port-forwards/port-forward-api-gateway.sh &
chmod +x k8s/port-forward/port-forward-rabbitmq.sh
nohup k8s/port-forward/port-forward-rabbitmq.sh &