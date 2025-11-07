# PySpark DataFrame Word Count (uses spark SQL functions)
# Run with: spark-submit df_wordcount.py [input_path] [output_path(optional)]
import sys
from pyspark.sql import SparkSession
from pyspark.sql.functions import explode, split, col

spark = SparkSession.builder.appName("DataFrame WordCount").getOrCreate()

input_path = sys.argv[1] if len(sys.argv) > 1 else 'input.txt'
output_path = sys.argv[2] if len(sys.argv) > 2 else None

df = spark.read.text(input_path)  # column 'value'
words = df.select(explode(split(col('value'), '\\s+')).alias('word')).filter(col('word') != '')
counts = words.groupBy('word').count().orderBy(col('count').desc())

if output_path:
    counts.write.mode('overwrite').csv(output_path, header=True)
else:
    counts.show(20, truncate=False)

spark.stop()
