FROM ubuntu:22.04
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update \
 && apt-get install -y --no-install-recommends sipvicious sip-tester tcpdump iproute2 iputils-ping \
 && rm -rf /var/lib/apt/lists/*
WORKDIR /scripts
COPY scripts/ /scripts/
RUN chmod +x /scripts/*.sh
CMD ["sleep", "infinity"]
