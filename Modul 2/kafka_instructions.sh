#!/bin/bash
# This script contains steps to run Zookeeper, Kafka broker, create topic, produce and consume.
KAFKA_HOME="/path/to/kafka"  # set to your Kafka extracted dir

echo "Step 1: Start Zookeeper (run in a separate terminal):"
echo "${KAFKA_HOME}/bin/zookeeper-server-start.sh ${KAFKA_HOME}/config/zookeeper.properties"

echo ""
echo "Step 2: Start Kafka broker (in another terminal):"
echo "${KAFKA_HOME}/bin/kafka-server-start.sh ${KAFKA_HOME}/config/server.properties"

echo ""
echo "Step 3: Create topic 'uji-praktikum' (run once):"
echo "${KAFKA_HOME}/bin/kafka-topics.sh --create --topic uji-praktikum --bootstrap-server localhost:9092 --partitions 1 --replication-factor 1"

echo ""
echo "Step 4: Console producer (type messages, Enter to send):"
echo "${KAFKA_HOME}/bin/kafka-console-producer.sh --topic uji-praktikum --bootstrap-server localhost:9092"

echo ""
echo "Step 5: Console consumer (read from beginning):"
echo "${KAFKA_HOME}/bin/kafka-console-consumer.sh --topic uji-praktikum --from-beginning --bootstrap-server localhost:9092"
