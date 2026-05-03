FROM alpine:latest
RUN apk add --no-cache wget unzip
RUN wget https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip && unzip Xray-linux-64.zip && rm Xray-linux-64.zip && chmod +x xray
COPY config.json /config.json
CMD ["./xray", "run", "-config", "config.json"]
