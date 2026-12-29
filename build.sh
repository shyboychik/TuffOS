#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$SCRIPT_DIR"
PROFILE_DIR="$PROJECT_ROOT/iso/profile"
REPO_DIR="$PROJECT_ROOT/packages/repo"

WORK_DIR="${TUFFOS_WORK_DIR:-"$PROJECT_ROOT/work"}"
OUT_DIR="${TUFFOS_OUT_DIR:-"$PROJECT_ROOT/out"}"

TMP_PACMAN_CONF="$(mktemp)"
trap 'rm -f "$TMP_PACMAN_CONF"' EXIT

sed "s|@TUFFOS_REPO_DIR@|$REPO_DIR|g" "$PROFILE_DIR/pacman.conf" > "$TMP_PACMAN_CONF"

mkdir -p "$WORK_DIR" "$OUT_DIR"

mkarchiso -w "$WORK_DIR" -o "$OUT_DIR" -C "$TMP_PACMAN_CONF" "$PROFILE_DIR"
