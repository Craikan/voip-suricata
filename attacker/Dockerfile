FROM debian:12-slim
RUN apt-get update \
 && apt-get install -y --no-install-recommends sipvicious sip-tester tcpdump iproute2 iputils-ping \
 && rm -rf /var/lib/apt/lists/*
WORKDIR /scripts
COPY scripts/ /scripts/
RUN chmod +x /scripts/*.sh
CMD ["sleep", "infinity"]
