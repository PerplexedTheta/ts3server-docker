#!/usr/bin/env bash

. /usr/bin/setdockerenv

if [[ -z "$(tty)" ]]; then
    echo -ne "[ERR]\tNo tty detected - please add `tty: true` to your compose\n"
    exit 1
fi

if [[ ! -d "${TS3SERVER_ROOT}" ]]; then
    echo -ne "[ERR]\t${TS3SERVER_ROOT} not found - please mount a volume here\n"
    exit 1
fi
if [[ ! -f "${TS3SERVER_BIN}" ]]; then
    tar -xvf /files/ts3server.tbz2 -C /tmp
    mv /tmp/teamspeak3-server_linux_amd64/* /ts3server
fi

cd ${TS3SERVER_ROOT}
exec ${EMULATOR} ${TS3SERVER_BIN} ${TS3SERVER_ARGS}
