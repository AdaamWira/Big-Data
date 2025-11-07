# Praktikum HDFS

## Instalasi via Docker
```
docker pull sequenceiq/hadoop-docker:2.7.0
docker run -it sequenceiq/hadoop-docker:2.7.0 /etc/bootstrap.sh -bash
```

## Eksperimen
```
hdfs namenode -format
start-dfs.sh
hdfs dfs -mkdir /praktikum
hdfs dfs -put dataset.csv /praktikum/
hdfs dfs -ls /praktikum/
hdfs dfs -cat /praktikum/dataset.csv
```
