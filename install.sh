#!/bin/sh
set -eu

install_unaware() (
    set -eu
    base=https://github.com/mikegorelikoff/unaware/releases/download/v0.1.0
    case "$(uname -s)/$(uname -m)" in
        Darwin/arm64) os=macos; uv_target=aarch64-apple-darwin; uv_hash=e419bf07533bdbf48795fc793601c834dd79db57a8c49ce8e25cfe3a8639958d; pack_hash=aa9a87dee5aacfc22c9b9bfa45832ead543ee53adbe26fd7fc17ac3af2c4dfb4 ;;
        Linux/aarch64|Linux/arm64) os=linux; uv_target=aarch64-unknown-linux-gnu; uv_hash=14590f644805a6234ffe071154340669e38137f38e60aa9629690119704107d2; pack_hash=e786a594504b6425d4bfef6bde389acb4f6a9cc7c74f2bcc156a46bfea357143 ;;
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
    echo 'Open a new Codex or Claude Code session and say: Activate software-factory'
)
install_unaware
