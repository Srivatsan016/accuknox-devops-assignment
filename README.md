# AccuKnox DevOps Trainee Assignment — Srivatsan G

## Problem 1: Wisecow on Kubernetes with CI/CD and TLS
- `Dockerfile` containerizes Wisecow (Ubuntu, fortune-mod, cowsay, netcat), runs as non-root, exposes port 4499, includes a healthcheck.
- `k8s/namespace.yaml`, `k8s/deployment.yaml` (2 replicas, probes, resource limits, security context), `k8s/service.yaml` (LoadBalancer 80 -> 4499).
- `k8s/ingress.yaml` enables TLS through NGINX Ingress + cert-manager (letsencrypt-prod), HTTP redirects to HTTPS. Replace `wisecow.example.com` with a real domain pointing to the ingress.
- `.github/workflows/ci-cd.yaml` builds and pushes the image to GitHub Container Registry (GHCR) on every push to `main`. Continuous Deployment job runs when repository variable `ENABLE_CD=true` and secret `KUBE_CONFIG` are set; it updates the deployment image and waits for rollout.

### Run locally
```bash
docker build -t wisecow .
docker run -p 4499:4499 wisecow
# open http://localhost:4499
```

### Deploy to Kubernetes
```bash
kubectl apply -f k8s/namespace.yaml
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml
kubectl apply -f k8s/ingress.yaml   # after cert-manager + ingress-nginx are installed
kubectl -n wisecow get pods,svc,ingress
```

## Problem 2: Automation scripts (2 objectives chosen)
1. `scripts/system-health.sh` — CPU, memory, disk and process count; alerts to console + log file when a threshold (default 80%) is crossed.
   ```bash
   ./scripts/system-health.sh
   CPU_THRESHOLD=70 ./scripts/system-health.sh
   ```
2. `scripts/app-health-checker.sh` — checks HTTP status code and reports UP/DOWN with logging.
   ```bash
   ./scripts/app-health-checker.sh http://localhost:4499
   ```
