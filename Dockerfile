# SPDX-FileCopyrightText: © 2025 VEXXHOST, Inc.
# SPDX-License-Identifier: GPL-3.0-or-later

FROM debian:13-slim
RUN groupadd -g 42424 nova && \
    useradd -u 42424 -g 42424 -M -d /var/lib/nova -s /bin/bash -c "Nova User" nova && \
    mkdir -p /etc/nova /var/log/nova /var/lib/nova /var/cache/nova && \
    chown -Rv nova:nova /etc/nova /var/log/nova /var/lib/nova /var/cache/nova
RUN apt-get update -qq && \
    apt-get install -qq -y --no-install-recommends \
        iproute2 \
        openssh-server \
        openssh-client && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*
RUN chown -R nova: /etc/ssh && \
    mkdir -p /var/run/sshd && \
    chmod 0755 /var/run/sshd
