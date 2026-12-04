FROM debian:12-slim
RUN apt-get update \
 && apt-get install -y --no-install-recommends asterisk \
 && rm -rf /var/lib/apt/lists/*
EXPOSE 5060/udp
CMD ["asterisk", "-f"]
