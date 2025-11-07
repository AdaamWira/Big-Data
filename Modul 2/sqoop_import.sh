#!/bin/bash
# Edit the variables below to match your environment
MYSQL_USER="root"
MYSQL_PASS="password_anda"
MYSQL_DB="company"
MYSQL_TABLE="employees"
SQOOP_HOME="/path/to/sqoop"   # change to your Sqoop install dir
TARGET_DIR="/user/hadoop/employees"
HADOOP_BIN=$(which hdfs || echo "/usr/bin/hdfs")

if [ ! -x "${SQOOP_HOME}/bin/sqoop" ]; then
  echo "Warning: sqoop not found in SQOOP_HOME. Edit sqoop_import.sh to set correct path."
fi

# Ensure MySQL JDBC connector present (user must copy mysql-connector-java-*.jar into $SQOOP_HOME/lib)
echo "Running Sqoop import..."
${SQOOP_HOME}/bin/sqoop import           --connect jdbc:mysql://localhost/${MYSQL_DB}           --username ${MYSQL_USER}           --password "${MYSQL_PASS}"           --table ${MYSQL_TABLE}           --target-dir ${TARGET_DIR}           -m 1
