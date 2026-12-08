# 06 – Kubernetes lokal mit kind

> **Note:** Everything runs locally against [LocalStack](https://www.localstack.cloud/) (AWS emulation). No real AWS account or resources are used.

Lokaler Kubernetes-Cluster mit kind (Kubernetes in Docker). Darauf läuft ein nginx-Deployment mit zwei Replikas, das über einen Service und port-forward erreichbar ist.

## Umgebung

- Windows, Docker Desktop
- kind v0.33.0, Kubernetes v1.37.0
- kubectl

## Ablauf

### 1. Cluster erstellen

```powershell
kind create cluster --name portfolio
kubectl cluster-info --context kind-portfolio
kubectl get nodes
```

![Cluster erstellen](screenshots/01-cluster-create.png)
![Node Ready](screenshots/02-nodes-ready.png)

Direkt nach dem Start steht der Node kurz auf NotReady, bis das CNI bereit ist. Nach etwa einer Minute ist er Ready.

### 2. Deployment und Service

```powershell
kubectl apply -f deployment.yaml
kubectl apply -f service.yaml
kubectl get deployments
kubectl get pods -o wide
kubectl get svc
```

- `deployment.yaml`: nginx:1.27 mit 2 Replikas
- `service.yaml`: ClusterIP-Service auf Port 80

![Deployment, Pods, Service](screenshots/03-deployment-pods-svc.png)

### 3. Zugriff per port-forward

```powershell
kubectl port-forward svc/web 8080:80
```

![port-forward](screenshots/04-port-forward.png)
![nginx im Browser](screenshots/05-browser-nginx.png)

### 4. Self-Healing

Ein Pod wird gelöscht, das Deployment erstellt automatisch einen neuen und hält die Zahl der Replikas bei 2.

```powershell
kubectl delete pod <pod-name>
kubectl get pods
```

![Self-Healing](screenshots/06-self-healing.png)

## Aufräumen

```powershell
kind delete cluster --name portfolio
```

## Gelernt

- Unterschied zwischen Deployment (gewünschter Zustand) und Pod (laufende Instanz)
- Service als stabiler Zugangspunkt für wechselnde Pods
- Der Deployment-Controller gleicht den Ist-Zustand laufend mit dem Soll-Zustand ab
