#!/usr/bin/env bash
# SPDX-License-Identifier: BSD-2-Clause
# Copyright (c) 2026 honeok <i@honeok.com>

set -eEuo pipefail

get_tag() {
    local repo

    repo="$1"

    gh api --paginate "repos/$repo/tags?per_page=100" --jq '.[].name | sub("^v"; "") | select(test("^[0-9]+(\\.[0-9]+)+$"))' | sort -V | tail -n 1
}

NGX_ACME_MODULE="$(get_tag "nginx/nginx-acme")"
NGX_AUTH_JWT_MODULE="$(get_tag "kjdev/nginx-auth-jwt")"
NGX_CACHE_PURGE_MODULE="$(get_tag "nginx-modules/ngx_cache_purge")"
RESTY_HEADERS_MORE_MODULE="$(get_tag "openresty/headers-more-nginx-module")"
NGX_ZSTD_MODULE="$(get_tag "GetPageSpeed/zstd-nginx-module")"
NGX_STRIP_BINARIES="1"

{
    echo "NGX_ACME_MODULE=$NGX_ACME_MODULE"
    echo "NGX_AUTH_JWT_MODULE=$NGX_AUTH_JWT_MODULE"
    echo "NGX_CACHE_PURGE_MODULE=$NGX_CACHE_PURGE_MODULE"
    echo "RESTY_HEADERS_MORE_MODULE=$RESTY_HEADERS_MORE_MODULE"
    echo "NGX_ZSTD_MODULE=$NGX_ZSTD_MODULE"
    echo "NGX_STRIP_BINARIES=$NGX_STRIP_BINARIES"
} \
    >> "$GITHUB_ENV"
