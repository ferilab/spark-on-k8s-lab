#!/usr/bin/env bash
set -euo pipefail

# -----------------------------
# Configuration
# -----------------------------
SPARK_IMAGE="spark:local"
NAMESPACE="spark"
JOB_NAME="spark-heavy"
JOB_FILE="/opt/app/jobs/heavy_job.py"

# Get Kubernetes API server
K8S_API=$(kubectl config view --minify -o jsonpath='{.clusters[0].cluster.server}')

# -----------------------------
# Submit Spark job
# -----------------------------
docker run --rm "$SPARK_IMAGE" \
  spark-submit \
    --master "k8s://$K8S_API" \
    --deploy-mode cluster \
    --name "$JOB_NAME" \
    --conf spark.executor.instances=3 \
    --conf spark.executor.memory=1g \
    --conf spark.kubernetes.namespace="$NAMESPACE" \
    --conf spark.kubernetes.container.image="$SPARK_IMAGE" \
    "$JOB_FILE"

# -----------------------------
# Get driver pod logs
# -----------------------------
echo "Waiting for driver pod..."
sleep 5  # give Kubernetes a moment to start the driver

DRIVER_POD=$(kubectl get pods -n "$NAMESPACE" \
    -l spark-role=driver,spark-app-name="$JOB_NAME" \
    -o jsonpath='{.items[0].metadata.name}')

echo "Driver pod: $DRIVER_POD"
echo "===== DRIVER LOGS ====="
kubectl logs -n "$NAMESPACE" "$DRIVER_POD"
