FROM debian:bookworm-slim

RUN apt-get update && \
    apt-get install -y --no-install-recommends gcc libc6-dev libmodbus-dev && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY include/ include/
COPY src/ src/
COPY config.json .

RUN gcc -Iinclude src/main.c src/utils.c src/pump.c src/modbus_server.c -o pump_sim -lmodbus

EXPOSE 5020

CMD ["./pump_sim"]
