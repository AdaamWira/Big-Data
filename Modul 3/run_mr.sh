# Example script to run Hadoop Streaming job (MapReduce) - adjust HADOOP_HOME and paths
# Make executable: chmod +x run_mr.sh
HADOOP_STREAMING_JAR="$HADOOP_HOME/share/hadoop/tools/lib/hadoop-streaming-*.jar"
INPUT_HDFS="/user/latihan_mr/input"
OUTPUT_HDFS="/user/latihan_mr/output_mr"

hdfs dfs -mkdir -p ${INPUT_HDFS}
hdfs dfs -put -f input.txt ${INPUT_HDFS}

hadoop jar ${HADOOP_STREAMING_JAR} \            -files mapper.py,reducer.py \            -mapper mapper.py \            -reducer reducer.py \            -input ${INPUT_HDFS} \            -output ${OUTPUT_HDFS}
