#!/usr/bin/env bash
set -x

source "$(dirname "$0")/prologue.sh"

# shellcheck disable=SC2154
g_env_file="${base_dir}/secrets/oracle.compose.env"

#############################################
##  functions
#############################################

create_starter_cred_file() {
  local cred_file=$1

  cat <<EOF > ${cred_file}
## 23ai section
ORACLE_23ai_PWD=tiger
EOF
}

check_credentials() {
  if [[ ! -f ${g_env_file} ]]; then
      create_starter_cred_file "${g_env_file}"
  fi
}
#############################################

check_credentials

# shellcheck disable=SC2154
docker compose --env-file "${g_env_file}" -f "${compose_dir}"/oracle-compose.yaml "$@"
