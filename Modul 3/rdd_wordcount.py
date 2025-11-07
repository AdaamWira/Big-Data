# PySpark RDD Word Count
# Run with: spark-submit rdd_wordcount.py [input_path] [output_path(optional)]
import sys
from pyspark.sql import SparkSession

spark = SparkSession.builder.appName("RDD WordCount").getOrCreate()
sc = spark.sparkContext

input_path = sys.argv[1] if len(sys.argv) > 1 else 'input.txt'
output_path = sys.argv[2] if len(sys.argv) > 2 else None

lines = sc.textFile(input_path)
words = lines.flatMap(lambda line: line.lower().split())
pairs = words.map(lambda w: (w, 1))
counts = pairs.reduceByKey(lambda a,b: a+b)

if output_path:
    counts.map(lambda kv: f"{kv[0]}\t{kv[1]}").saveAsTextFile(output_path)
else:
    for w,c in counts.take(20):
        print(f"{w}: {c}")

spark.stop()
