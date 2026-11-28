FROM docker.elastic.co/elasticsearch/elasticsearch:9.1.3

USER root

ENV VERSION=9.1.3

WORKDIR /opt/ELKrack

# Copy required directories and files
COPY licenses/ ./licenses/
COPY output/ ./output/
COPY README.md ./
COPY build_crack_jar.sh ./

# Build the JAR
RUN chmod +x build_crack_jar.sh && \
    ./build_crack_jar.sh

# Back up the original JAR and apply the replacement
RUN cp /usr/share/elasticsearch/modules/x-pack-core/x-pack-core-${VERSION}.jar \
       /usr/share/elasticsearch/modules/x-pack-core/x-pack-core-${VERSION}.jar.bak && \
    cp ./output/x-pack-core-${VERSION}.crack.jar \
       /usr/share/elasticsearch/modules/x-pack-core/x-pack-core-${VERSION}.jar

# Restore Elasticsearch working directory
WORKDIR /usr/share/elasticsearch

# Restore non-root user
USER 1000:0
