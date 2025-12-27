
# Simple wordcount example using PySpark
from pyspark.sql import SparkSession
import sys


def main():
    spark = SparkSession.builder.appName("wordcount").getOrCreate()
    sc = spark.sparkContext

    data = [
        "hello world",
        "hello kubernetes",
        "spark on k8s",
        "hello spark",
    ]

    rdd = sc.parallelize(data)
    counts = rdd.flatMap(lambda line: line.split()) \
        .map(lambda w: (w, 1)) \
        .reduceByKey(lambda a, b: a + b)

    for word, cnt in counts.collect():
        print(f"{word}: {cnt}")

    spark.stop()


if __name__ == '__main__':
    main()