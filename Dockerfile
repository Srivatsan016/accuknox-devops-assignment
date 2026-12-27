FROM ubuntu:22.04
RUN apt-get update && apt-get install -y --no-install-recommends fortune-mod cowsay netcat-openbsd ca-certificates && rm -rf /var/lib/apt/lists/* && useradd -m wisecow
WORKDIR /app
ENV PATH="/usr/games:$PATH"
COPY wisecow.sh .
RUN chmod +x wisecow.sh && chown -R wisecow:wisecow /app
USER 1000
EXPOSE 4499
HEALTHCHECK --interval=30s --timeout=3s CMD nc -z localhost 4499 || exit 1
CMD ["./wisecow.sh"]
