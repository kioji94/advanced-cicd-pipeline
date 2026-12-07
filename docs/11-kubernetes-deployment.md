# Step 11: Kubernetes deployment

Manifests in `kubernetes/`: Namespace `demo-app`, Deployment (2 replicas, probes, resource limits, pull secret) and Service type LoadBalancer.

## Manual deploy
```bash
kubectl apply -f kubernetes/namespace.yaml
kubectl -n demo-app apply -f kubernetes/deployment.yaml -f kubernetes/service.yaml
kubectl -n demo-app get pods,svc
```

## From the pipeline
The **Deploy to EKS** stage applies the manifests, runs `kubectl set image` with the build-numbered image, and waits on `rollout status`.

## Reach the app
```bash
kubectl -n demo-app get svc demo-app
curl http://<EXTERNAL-HOST>/health
```
The AWS load balancer can take a couple of minutes to become reachable.

## Troubleshooting
- `ImagePullBackOff`: missing/incorrect `jfrog-pull-secret` or wrong image path.
- `Pending` pods: check node capacity with `kubectl describe pod`.
- Rollback: `kubectl -n demo-app rollout undo deployment/demo-app`.
