
#!/usr/bin/env bash
set -euo pipefail


# This script is a lightweight example that runs the included Python job when the container starts.
# For production you typically use spark-submit from a separate driver pod.


PYSPARK_PYTHON=${PYSPARK_PYTHON:-python3}


$SPARK_HOME/bin/spark-submit \
    --master local[2] \
    --deploy-mode client \
    /opt/app/jobs/wordcount.py



