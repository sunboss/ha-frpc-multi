ARG BUILD_FROM=ghcr.io/home-assistant/aarch64-base:3.18
FROM ${BUILD_FROM}

RUN apk add --no-cache jq curl

ARG FRP_VERSION=0.61.1
RUN ARCH=$(uname -m) && \
    case "$ARCH" in \
      aarch64) FRP_ARCH="arm64" ;; \
      x86_64)  FRP_ARCH="amd64" ;; \
      armv7l)  FRP_ARCH="arm" ;; \
      *)       FRP_ARCH="amd64" ;; \
    esac && \
    curl -fsSL "https://github.com/fatedier/frp/releases/download/v${FRP_VERSION}/frp_${FRP_VERSION}_linux_${FRP_ARCH}.tar.gz" | \
    tar xzf - --strip-components=1 -C /usr/local/bin "frp_${FRP_VERSION}_linux_${FRP_ARCH}/frpc"

COPY run.sh /
RUN chmod +x /run.sh

CMD ["/run.sh"]
