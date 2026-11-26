#!/bin/sh
set -eu

install_unaware() (
    set -eu
    base=https://github.com/mikegorelikoff/unaware/releases/download/v0.2.0
    case "$(uname -s)/$(uname -m)" in
        Darwin/arm64) os=macos; uv_target=aarch64-apple-darwin; uv_hash=e419bf07533bdbf48795fc793601c834dd79db57a8c49ce8e25cfe3a8639958d; pack_hash=e4c124dd61530c3aa0c3c7303ceb37da49d6b734e8d04534c60cec51de4c3f1e ;;
        Linux/aarch64|Linux/arm64) os=linux; uv_target=aarch64-unknown-linux-gnu; uv_hash=14590f644805a6234ffe071154340669e38137f38e60aa9629690119704107d2; pack_hash=1637ab50a473cde098e1718f48642c5590516bcddcc02c76a3a70aa470c99299 ;;
        *) echo "unaware supports Apple silicon and ARM64 Linux (glibc)." >&2; exit 1 ;;
    esac
    command -v git >/dev/null || { echo "Install Git and rerun this command." >&2; exit 1; }
    scratch=$(mktemp -d)
    trap 'rm -rf "$scratch"' EXIT
    trap 'exit 1' HUP INT TERM

    fetch() {
        curl --proto '=https' --tlsv1.2 -fsSL --retry 3 "$1" -o "$2"
    }
    verify() {
        if command -v sha256sum >/dev/null 2>&1; then
            actual=$(sha256sum < "$1")
        else
            actual=$(shasum -a 256 < "$1")
        fi
        [ "${actual%% *}" = "$2" ] || { echo "Checksum mismatch for $1" >&2; exit 1; }
    }
    if ! command -v uv >/dev/null 2>&1; then
        fetch "https://github.com/astral-sh/uv/releases/download/0.13.10/uv-$uv_target.tar.gz" "$scratch/uv.tgz"
        verify "$scratch/uv.tgz" "$uv_hash"
        tar -xzf "$scratch/uv.tgz" -C "$scratch"
        PATH="$scratch/uv-$uv_target:$PATH"
        export PATH
    fi
    fetch "$base/unaware-$os-arm64.tar.gz" "$scratch/release.tgz"
    verify "$scratch/release.tgz" "$pack_hash"
    tar -xzf "$scratch/release.tgz" -C "$scratch"
    pack="$scratch/software-factory"
    uv run --no-project --managed-python --python 3.12 python "$pack/installer/install.py" --root "${UNAWARE_ROOT:-$HOME}" --wheelhouse "$pack/wheelhouse"
    root=$(cd "${UNAWARE_ROOT:-$HOME}" && pwd -P)
    bindir="$root/.software-factory/bin"
    mkdir -p "$bindir"
    launcher=$(mktemp "$bindir/unaware.XXXXXX")
    cat > "$launcher" <<'LAUNCHER'
#!/bin/sh
set -eu
root=${UNAWARE_ROOT:-$HOME}
skill="$root/.agents/skills/software-factory"
release=$(cd -P "$skill" && cd ../.. && pwd -P)
case "${1:-ui}" in
  --version|version) echo 'unaware 0.2.0'; exit 0 ;;
  package)
    shift
    exec "$release/.venv/bin/python" -I -B "$skill/scripts/control.py" production-package "$@" ;;
  init)
    shift
    project=${1:-$PWD}
    [ "$#" -le 1 ] || { echo 'Usage: unaware init [project-directory]' >&2; exit 2; }
    mkdir -p "$project"
    cd "$project"
    if ! git rev-parse --show-toplevel >/dev/null 2>&1; then git init -q -b main .; fi
    project=$(git rev-parse --show-toplevel)
    cd "$project"
    if ! git rev-parse --verify HEAD >/dev/null 2>&1; then
        git -c core.hooksPath=/dev/null commit --allow-empty --only -qm 'Initialize factory project'
    fi
    mkdir -p .factory
    if [ ! -e .factory/workflow.toon ]; then
        (set -C; printf '%s\n' 'parallelism: 2' 'max_tasks: 128' 'timeout_seconds: 120' > .factory/workflow.toon)
    fi
    echo "Project ready: $project"
    exit 0 ;;
  ui) [ "$#" -eq 0 ] || shift ;;
  --help|-h) echo 'Usage: unaware init [project-directory] | unaware ui [--project PATH] [--state PATH] [--port PORT] [--host claude|codex] | unaware package --help'; exit 0 ;;
  *) echo 'Use unaware ui --help for workspace options.' >&2; exit 2 ;;
esac
project="$PWD"
state=''
port=8844
host=claude
while [ "$#" -gt 0 ]; do
    case "$1" in
        -h|--help) exec "$release/.venv/bin/python" -I -B "$skill/scripts/control.py" workspace --help ;;
        --project) project=$2 ;;
        --state) state=$2 ;;
        --port) port=$2 ;;
        --host) host=$2 ;;
        *) echo "Unknown option: $1" >&2; exit 2 ;;
    esac
    shift 2
done
exec "$release/.venv/bin/python" -I -B "$skill/scripts/control.py" workspace --project "$project" --state "${state:-$project/_factory/runtime}" --port "$port" --host "$host"
LAUNCHER
    chmod 755 "$launcher"
    mv -f "$launcher" "$bindir/unaware"
    echo "Launch the operator UI from your project: $bindir/unaware ui"
    echo 'Open a new Codex or Claude Code session and say: Activate software-factory'
)
install_unaware
