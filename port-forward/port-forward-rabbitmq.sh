while true
do
    kubectl port-forward svc/rabbitmq-management 15672:15672 --address=0.0.0.0 || continue
    sleep 2
done