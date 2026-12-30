# Hadoop HDFS Activity

Files:
- HDFS_Activity.ipynb: Google Colab notebook.
- hdfs_activity.sh: Linux shell script (requires running HDFS and configured Hadoop).
- hello.txt: sample input.

Notebook assumes Hadoop 3.5.0 is installed at /content/hadoop-3.5.0, Java 21 is installed at the specified path, and NameNode/DataNode are already running. It does not install or start Hadoop. Run cells sequentially; the last cell deletes /bda_hdfs_enhancement. Shell script: bash hdfs_activity.sh
