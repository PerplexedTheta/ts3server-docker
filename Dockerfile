FROM ts3server AS initial

FROM ubuntu:noble

ARG TARGETARCH

ARG TS3SERVER_VERSION
ARG TS3SERVER_ROOT="/ts3server"
ARG TS3SERVER_BIN="${TS3SERVER_ROOT}/ts3server"

ARG TS3SERVER_URL=""https://files.teamspeak-services.com/releases/server/${TS3SERVER_VERSION:-3.13.7}/teamspeak3-server_linux_amd64-${TS3SERVER_VERSION:-3.13.7}.tar.bz2

COPY files/payload.tgz /tmp

RUN /usr/bin/apt update && \
    /usr/bin/apt install -y \
        adduser \
        bzip2 \
        ca-certificates \
        curl \
        debconf \
        file \
        gpg \
        passwd \
        screen \
        sed \
        tar \
        wget \
        xz-utils && \
    /usr/bin/mkdir /tmp/payload && \
    /usr/bin/tar -xvf /tmp/payload.tgz -C /tmp/payload && \
    /usr/bin/mv /tmp/payload/entrypoint.sh / && \
    /usr/bin/mv /tmp/payload/setenv.sh /usr/bin/setdockerenv && \
    . /usr/bin/setdockerenv && \
    /usr/bin/sh -c /tmp/payload/install_deps.sh && \
    /usr/bin/sh -c /tmp/payload/install_box64+box32.sh && \
    /usr/bin/mkdir -p /files && \
    /usr/bin/wget -O /files/ts3server.tbz2 ${TS3SERVER_URL} && \
    /usr/bin/rm -rf /tmp/payload && \
    /usr/bin/rm -rf /var/lib/apt/lists/*

ENV TARGETARCH="${TARGETARCH}"

ENV TS3SERVER_LICENSE="decline"
ENV TS3SERVER_ROOT="${TS3SERVER_ROOT}"
ENV TS3SERVER_BIN="${TS3SERVER_BIN}"
ENV TS3SERVER_ARGS=""

EXPOSE 9987/udp
EXPOSE 30033/tcp
EXPOSE 10022/tcp

CMD ["/entrypoint.sh"]
