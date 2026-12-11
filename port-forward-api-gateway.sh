while true
do
    kubectl port-forward svc/api-gateway 6000:6000 --address=0.0.0.0 || continue
    sleep 2
done