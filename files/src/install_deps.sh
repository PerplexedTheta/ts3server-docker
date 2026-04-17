#!/usr/bin/env bash

apt update
apt install -y libc6 \
    libcrypt1 \
    libgcc-s1 \
    libgl1 \
    libgl1-mesa-dri \
    libgpg-error0 \
    libstdc++6 \
    libtcmalloc-minimal4t64 \
    libudev1 \
    libva-x11-2 \
    libva2 \
    libxcb-dri3-0 \
    libxcb1 \
    libxi6 \
    libxinerama1 || exit 1
