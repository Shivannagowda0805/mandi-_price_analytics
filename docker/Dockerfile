FROM ubuntu:20.04
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y openjdk-8-jdk openssh-server openssh-client wget curl python3 python3-pip procps bc && rm -rf /var/lib/apt/lists/*

ENV JAVA_HOME=/usr/lib/jvm/java-8-openjdk-amd64
ENV HADOOP_HOME=/opt/hadoop HIVE_HOME=/opt/hive PIG_HOME=/opt/pig
ENV HADOOP_CONF_DIR=/opt/hadoop/etc/hadoop
ENV PATH=$PATH:/opt/hadoop/bin:/opt/hadoop/sbin:/opt/hive/bin:/opt/pig/bin

RUN wget -q https://archive.apache.org/dist/hadoop/common/hadoop-2.10.2/hadoop-2.10.2.tar.gz && tar -xzf hadoop-2.10.2.tar.gz -C /opt && mv /opt/hadoop-2.10.2 /opt/hadoop && rm hadoop-2.10.2.tar.gz
RUN wget -q https://archive.apache.org/dist/hive/hive-2.3.9/apache-hive-2.3.9-bin.tar.gz && tar -xzf apache-hive-2.3.9-bin.tar.gz -C /opt && mv /opt/apache-hive-2.3.9-bin /opt/hive && rm apache-hive-2.3.9-bin.tar.gz
RUN wget -q https://archive.apache.org/dist/pig/pig-0.17.0/pig-0.17.0.tar.gz && tar -xzf pig-0.17.0.tar.gz -C /opt && mv /opt/pig-0.17.0 /opt/pig && rm pig-0.17.0.tar.gz

COPY conf/core-site.xml conf/hdfs-site.xml conf/mapred-site.xml conf/yarn-site.xml /opt/hadoop/etc/hadoop/
COPY conf/hive-site.xml /opt/hive/conf/
RUN sed -i 's|^export JAVA_HOME=.*|export JAVA_HOME=/usr/lib/jvm/java-8-openjdk-amd64|' /opt/hadoop/etc/hadoop/hadoop-env.sh

# passwordless ssh to localhost (needed by start-dfs.sh / start-yarn.sh)
RUN ssh-keygen -A && ssh-keygen -t rsa -P '' -f /root/.ssh/id_rsa && cat /root/.ssh/id_rsa.pub >> /root/.ssh/authorized_keys \
 && chmod 600 /root/.ssh/authorized_keys && printf 'Host *\n  StrictHostKeyChecking no\n  UserKnownHostsFile /dev/null\n' > /root/.ssh/config

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
EXPOSE 50070 8088 19888
WORKDIR /project
ENTRYPOINT ["/entrypoint.sh"]
