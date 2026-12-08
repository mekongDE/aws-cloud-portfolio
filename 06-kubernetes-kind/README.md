# 06 – Local Kubernetes with kind

> **Note:** Everything runs locally against [LocalStack](https://www.localstack.cloud/) (AWS emulation). No real AWS account or resources are used.

A local Kubernetes cluster built with kind (Kubernetes in Docker). It runs an nginx deployment with two replicas, reachable through a Service and `kubectl port-forward`.

## Environment

- Windows, Docker Desktop
- kind v0.33.0, Kubernetes v1.37.0
- kubectl

## Steps

### 1. Create the cluster

```powershell
kind create cluster --name portfolio
kubectl cluster-info --context kind-portfolio
kubectl get nodes
```

![Create cluster](screenshots/01-cluster-create.png)
![Node ready](screenshots/02-nodes-ready.png)

Right after startup the node shows `NotReady` for a short time until the CNI is ready. After about a minute it becomes `Ready`.

### 2. Deployment and Service

```powershell
kubectl apply -f deployment.yaml
kubectl apply -f service.yaml
kubectl get deployments
kubectl get pods -o wide
kubectl get svc
```

- `deployment.yaml`: nginx:1.27 with 2 replicas
- `service.yaml`: ClusterIP Service on port 80

![Deployment, pods, service](screenshots/03-deployment-pods-svc.png)

### 3. Access with port-forward

```powershell
kubectl port-forward svc/web 8080:80
```

![port-forward](screenshots/04-port-forward.png)
![nginx in the browser](screenshots/05-browser-nginx.png)

### 4. Self-healing

When a pod is deleted, the Deployment automatically creates a new one and keeps the replica count at 2.

```powershell
kubectl delete pod <pod-name>
kubectl get pods
```

![Self-healing](screenshots/06-self-healing.png)

## Cleanup

```powershell
kind delete cluster --name portfolio
```

## What I Learned

- The difference between a Deployment (desired state) and a Pod (running instance)
- A Service as a stable access point for changing pods
- The Deployment controller continuously reconciles the actual state with the desired state
