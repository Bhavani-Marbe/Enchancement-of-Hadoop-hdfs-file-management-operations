#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

# create
hdfs dfs -mkdir -p /bda_hdfs_enhancement/{today,input}
hdfs dfs -ls /bda_hdfs_enhancement

# upload
hdfs dfs -put -f hello.txt /bda_hdfs_enhancement/today/data.txt

# copy_retrieve
hdfs dfs -cp -f /bda_hdfs_enhancement/today/data.txt /bda_hdfs_enhancement/input/data.txt
hdfs dfs -cat /bda_hdfs_enhancement/input/data.txt
hdfs dfs -get -f /bda_hdfs_enhancement/input/data.txt retrieved_data.txt

# metadata
hdfs dfs -ls -h /bda_hdfs_enhancement/today
hdfs dfs -ls -h /bda_hdfs_enhancement/input
hdfs dfs -stat "Name: %n | Size: %b bytes | Permissions: %a | Replication: %r" /bda_hdfs_enhancement/input/data.txt

# permissions
hdfs dfs -chmod 640 /bda_hdfs_enhancement/input/data.txt
hdfs dfs -stat "File permissions: %a" /bda_hdfs_enhancement/input/data.txt

# integrity
sha256sum hello.txt retrieved_data.txt

# delete_verify
hdfs dfs -rm -r -f /bda_hdfs_enhancement
if hdfs dfs -test -e /bda_hdfs_enhancement; then echo 'ERROR: Directory still exists'; else echo 'SUCCESS: Directory no longer exists'; fi
