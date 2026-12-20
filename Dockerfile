# syntax=docker/dockerfile:1

# https://hub.docker.com/_/ubuntu/tags
FROM docker.io/library/ubuntu:26.04@sha256:a8417def3fc37c2d8cf513fe69ef871d415a45a27847779fae461c5047710edd

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

# Install diagnostic utilities and Docker CLI
# hadolint ignore=DL3008,SC1091
RUN --mount=type=cache,target=/var/cache/apt,sharing=locked \
    rm -f /etc/apt/apt.conf.d/docker-clean && \
    export DEBIAN_FRONTEND=noninteractive && \
    apt-get update && \
    apt-get upgrade -y --no-install-recommends && \
    apt-get install -y --no-install-recommends \
        bash \
        bind9-dnsutils \
        ca-certificates \
        conntrack \
        curl \
        htop \
        httping \
        iperf3 \
        iproute2 \
        iputils-ping \
        jq \
        lsof \
        mtr-tiny \
        mysql-client \
        net-tools \
        netcat-openbsd \
        nmap \
        openssh-client \
        openssl \
        postgresql-client \
        psmisc \
        redis-tools \
        socat \
        strace \
        tcpdump \
        traceroute \
        vim \
        wget && \
    install -m 0755 -d /etc/apt/keyrings && \
    curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc && \
    echo "1500c1f56fa9e26b9b8f42452a553675796ade0807cdce11975eb98170b3a570  /etc/apt/keyrings/docker.asc" | sha256sum -c - && \
    chmod a+r /etc/apt/keyrings/docker.asc && \
    . /etc/os-release && \
    printf 'deb [arch=%s signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu %s stable\n' \
        "$(dpkg --print-architecture)" "${VERSION_CODENAME}" > /etc/apt/sources.list.d/docker.list && \
    apt-get update && \
    apt-get install -y --no-install-recommends docker-ce-cli && \
    cp /etc/skel/.bash_* /etc/skel/.profile /root/ && \
    apt-get autoremove -y && \
    rm -rf /var/lib/apt/lists/*

# Build metadata for OCI labels (placed late to preserve layer cache)
ARG COMMIT_REF="unknown"
ARG COMMIT_HASH="unknown"
ARG BUILD_DATE="unknown"

LABEL org.opencontainers.image.title="Docker DiagUtilsHost" \
      org.opencontainers.image.description="Ubuntu-based network, database, and container diagnostic toolbox" \
      org.opencontainers.image.authors="Nicholas de Jong <ndejong@psaintelligence.com>" \
      org.opencontainers.image.vendor="PSA Intelligence" \
      org.opencontainers.image.source="https://github.com/psaintelligence/docker-diagutilshost" \
      org.opencontainers.image.url="https://github.com/psaintelligence/docker-diagutilshost" \
      org.opencontainers.image.documentation="https://github.com/psaintelligence/docker-diagutilshost#readme" \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.version="${COMMIT_REF}" \
      org.opencontainers.image.revision="${COMMIT_HASH}" \
      org.opencontainers.image.created="${BUILD_DATE}"

HEALTHCHECK --interval=60s --timeout=5s --start-period=5s --retries=3 \
  CMD ["test", "-d", "/proc/1"]

CMD ["/bin/bash"]
