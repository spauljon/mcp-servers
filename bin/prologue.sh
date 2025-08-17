base_dir=$( cd "$(dirname "$0")/.." >/dev/null 2>&1 || exit ; pwd -P )
compose_dir=${base_dir}/compose

trap '{ popd ; }' EXIT

pushd "${base_dir}" || exit
