FROM ubuntu:24.04
WORKDIR /app
COPY health.sh .
RUN sed -i 's/\r$//' health.sh
CMD ["bash", "health.sh"]
