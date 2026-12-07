# Step 12: Monitoring (Prometheus and Grafana)

Install the kube-prometheus-stack Helm chart, which bundles Prometheus, Alertmanager, Grafana, node-exporter and kube-state-metrics.

```bash
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update
helm install monitoring prometheus-community/kube-prometheus-stack \
  --namespace monitoring --create-namespace \
  -f monitoring/prometheus-values.yaml
kubectl -n monitoring get pods
```

## Grafana
```bash
kubectl -n monitoring get svc monitoring-grafana
```
Open the EXTERNAL-IP/hostname. Login `admin`; change the `changeme` password in `prometheus-values.yaml` before installing (or set it with `--set grafana.adminPassword=...`). Do not commit a real password.

Built-in dashboards to open: "Kubernetes / Compute Resources / Namespace (Pods)" and select `demo-app`; "Node Exporter / Nodes".

## Prometheus
```bash
kubectl -n monitoring port-forward svc/monitoring-kube-prometheus-prometheus 9090
```
Open http://localhost:9090 and try `kube_pod_status_ready{namespace="demo-app"}` or `rate(container_cpu_usage_seconds_total{namespace="demo-app"}[5m])`.

## Note
The demo app does not expose Prometheus metrics, so you see pod and container metrics from the cluster, not app-level metrics. Adding `prom-client` to the app and a ServiceMonitor is a good next exercise.
