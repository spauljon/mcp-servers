#!/usr/bin/env bash

source "$(dirname "$0")/prologue.sh"

# shellcheck disable=SC2154
COMPOSE_IGNORE_ORPHANS=true docker compose \
    --env-file "${compose_dir}/../secrets/oracle.compose.env" \
    -f "${compose_dir}"/hapi-compose.yaml  \
    -f "${compose_dir}"/sba-compose.yaml  \
    -f "${compose_dir}"/oracle-compose.yaml "$@"
