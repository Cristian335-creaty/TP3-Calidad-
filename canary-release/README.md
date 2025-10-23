(The file `c:\Users\gilca\OneDrive\Documents\kubernetes\canary-release\README.md` exists, but is empty)
# Canary Release demo (Minikube)

This folder contains manifests and helper scripts to demonstrate a canary release with the nginx ingress controller on Minikube.

Prerequisites:
- minikube
- kubectl
- Docker (or use `minikube image load` / `minikube docker-env`)

Quick steps (Windows PowerShell):

1. Start minikube and enable ingress

```powershell
minikube start --driver=hyperv
minikube addons enable ingress
```

2. Build images (from repo root)

```powershell
docker build -t canary-v1:latest ./app/v1
docker build -t canary-v2:latest ./app/v2
# or: minikube image load canary-v1:latest ; minikube image load canary-v2:latest
```

3. Deploy manifests

```powershell
kubectl apply -f deployments/deployment-v1.yaml
kubectl apply -f deployments/deployment-v2.yaml
kubectl apply -f services/service-v1.yaml
kubectl apply -f services/service-v2.yaml
kubectl apply -f ingress/ingress.yaml
```

4. Add host entry (on Windows edit C:\Windows\System32\drivers\etc\hosts)

Add a line pointing canary.local to Minikube IP:

```powershell
minikube ip
# copy the IP and add to hosts file: <minikube-ip> canary.local
```

5. Run the staged tests

```powershell
cd tools
.\run-stages.ps1 -Stages @(5,10,15,30) -Requests 200 -Host canary.local
```

Evidence:
- Take screenshots of `kubectl get pods -l app=canary-app -o wide` and `kubectl get svc`
- Save output from the `run-stages` script runs (counts per stage)
- Include `kubectl describe ingress canary-ingress-canary` showing `canary-weight` annotation

Host file note: On Windows update C:\Windows\System32\drivers\etc\hosts as Administrator and add the line:

	<minikube-ip> canary.local
