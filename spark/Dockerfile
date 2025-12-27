
# Based on Apache Spark binary (vanilla) + OpenJDK
FROM eclipse-temurin:11-jre-jammy


ARG SPARK_VERSION=3.4.1
ARG HADOOP_VERSION=3


ENV SPARK_HOME=/opt/spark
ENV PATH=$SPARK_HOME/bin:$PATH


# Install curl and tar
RUN apt-get update && apt-get install -y curl tar bash python3 python3-pip && rm -rf /var/lib/apt/lists/*


# Download Spark prebuilt
RUN mkdir -p /opt && \
    curl -fSL "https://archive.apache.org/dist/spark/spark-${SPARK_VERSION}/spark-${SPARK_VERSION}-bin-hadoop${HADOOP_VERSION}.tgz" -o /tmp/spark.tgz && \
    tar -xzf /tmp/spark.tgz -C /opt && \
    mv /opt/spark-${SPARK_VERSION}-bin-hadoop${HADOOP_VERSION} ${SPARK_HOME} && \
    rm /tmp/spark.tgz


# Copy application files
WORKDIR /opt/app
COPY spark/jobs /opt/app/jobs
COPY spark/spark-defaults.conf ${SPARK_HOME}/conf/spark-defaults.conf
COPY spark/submit.sh /opt/app/submit.sh
RUN chmod +x /opt/app/submit.sh


# Lightweight user
RUN useradd -ms /bin/bash sparkuser
USER sparkuser


ENTRYPOINT ["bash", "/opt/app/submit.sh"]