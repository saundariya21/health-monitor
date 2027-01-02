FROM ubuntu:24.04
LABEL org.opencontainers.image.source=https://github.com/saundariya21/health-monitor
WORKDIR /app
COPY health.sh .
RUN sed -i 's/\r$//' health.sh
CMD ["bash", "health.sh"]
