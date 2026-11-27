FROM alpine:3.20

RUN apk add --no-cache ca-certificates curl unzip

ARG XRAY_VERSION=26.11.9
RUN curl -fsSL -o /tmp/xray.zip \
      "https://github.com/XTLS/Xray-core/releases/download/v${XRAY_VERSION}/Xray-linux-64.zip" \
    && unzip -o /tmp/xray.zip -d /usr/local/bin/ \
    && rm /tmp/xray.zip \
    && chmod +x /usr/local/bin/xray

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# Render injects $PORT at runtime; EXPOSE is documentation only.
EXPOSE 10000

CMD ["/entrypoint.sh"]
