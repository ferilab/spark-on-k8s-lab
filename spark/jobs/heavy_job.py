from pyspark.sql import SparkSession
import time

spark = SparkSession.builder.appName("heavy-job").getOrCreate()
sc = spark.sparkContext

# CPU-heavy task
rdd = sc.parallelize(range(10_000_000), 4)
result = rdd.map(lambda x: x * x).sum()

print("RESULT:", result)

time.sleep(60)  # keep executors alive so you can observe them
spark.stop()
