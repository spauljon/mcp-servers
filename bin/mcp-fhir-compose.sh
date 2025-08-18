#!/usr/bin/env bash

source "$(dirname "$0")/prologue.sh"

# shellcheck disable=SC2154
COMPOSE_IGNORE_ORPHANS=true docker compose -f "${compose_dir}"/mcp-fhir-compose.yaml "$@"
