#!/bin/bash
FLUME_HOME="/path/to/flume"  # set your flume home
CONF_FILE="conf/netcat-logger.conf"

if [ ! -x "${FLUME_HOME}/bin/flume-ng" ]; then
  echo "Edit flume_run.sh to set FLUME_HOME"
fi

${FLUME_HOME}/bin/flume-ng agent --conf ${FLUME_HOME}/conf --conf-file ${FLUME_HOME}/${CONF_FILE} --name a1 -Dflume.root.logger=INFO,console
