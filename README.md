# spark-on-k8s-lab
A local Kubernetes cluster based on Kind (Kubernetes in Docker) to manage spark &amp; K8s real-world data workloads


# spark-on-k8s-lab


Local lab for running Apache Spark on Kubernetes (Kind).


## What is included
- Kind cluster config for a 3-node local cluster
- Dockerfile to build an Apache Spark "vanilla" image
- Example PySpark job (wordcount)
- Minimal Kubernetes manifests (namespace, RBAC, example driver/executor templates)
- Notebook placeholder and Helm chart folder


## Quick start (overview)
1. Build Docker image:
```bash
docker build -t spark:local -f spark/Dockerfile .

2. Create kind cluster:

kind create cluster --config kind/kind-cluster.yaml

3. Load the Spark image into kind (so you don't need a registry):

kind load docker-image spark:local

4. Apply k8s namespace and RBAC:

kubectl apply -f k8s/spark-namespace.yaml
kubectl apply -f k8s/spark-rbac.yaml

5. Tests the image without Kubernetes:

docker run --rm spark:local

This will run the sample code and data (wordcount.py) and wou'll see something like this on the screen 

hello: 3
spark: 2
kubernetes: 1
world: 1


6. Submit two Spark jobs in two separate terminals (local driver in the pod or using spark-submit and spark-submit-heavy.sh to the K8s API). 

./spark-submit.sh (you might need to make your sh file executable first using: chmod +x spark-submit.sh)

This will schedule and run the sample codes and data (wordcount.py and heavy_job.py) on the k8s cluster so you'll see the same word counts and a complete the job description.

This shows how k8s manage and run multiple Spark jobs concurrently and

Add resource limits & contention

Deploy a long-running ML model (Deployment + Service)

Scale it with kubectl

Monitor everything with Prometheus/Grafana
