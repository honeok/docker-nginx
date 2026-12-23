#!/usr/bin/env bash
# SPDX-License-Identifier: BSD-2-Clause
# Copyright (c) 2026 honeok <i@honeok.com>

set -eEuo pipefail

show_url_args() {
    while (($#)); do
        case "$1" in
        [Hh][Tt][Tt][Pp]://* | [Hh][Tt][Tt][Pp][Ss]://* | [Mm][Aa][Gg][Nn][Ee][Tt]:*)
            echo "$1"
            ;;
        esac
        shift 1
    done
}

curl() {
    local i rc

    # 显示 url
    show_url_args "$@" >&2

    for ((i = 1; i <= 5; i++)); do
        if command curl --connect-timeout 10 --fail "$@"; then
            return 0
        else
            rc="$?"
            # 403 404 错误, 或已达最大重试次数
            if ((rc == 22 || i == 5)); then
                return "$rc"
            fi
            sleep 1
        fi
    done
}

curl -L -O https://github.com/nginx/pkg-oss/raw/master/alpine/alpine/nginx.conf
curl -L -O https://github.com/nginx/pkg-oss/raw/master/alpine/alpine/nginx.default.conf
curl -L -O https://github.com/nginx/docker-nginx/raw/master/entrypoint/docker-entrypoint.sh
curl -L -O https://github.com/nginx/docker-nginx/raw/master/entrypoint/10-listen-on-ipv6-by-default.sh
curl -L -O https://github.com/nginx/docker-nginx/raw/master/entrypoint/15-local-resolvers.envsh
curl -L -O https://github.com/nginx/docker-nginx/raw/master/entrypoint/20-envsubst-on-templates.sh
curl -L -O https://github.com/nginx/docker-nginx/raw/master/entrypoint/30-tune-worker-processes.sh
