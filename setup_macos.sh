#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR"

PYTHON_BIN="${PYTHON_BIN:-python3}"

if ! command -v "$PYTHON_BIN" >/dev/null 2>&1; then
  echo "[ERROR] python3 was not found in PATH."
  echo "[INFO] Install Python 3.11+ and rerun this script."
  exit 1
fi

if [[ ! -d ".venv" ]]; then
  echo "[INFO] Creating virtual environment..."
  "$PYTHON_BIN" -m venv .venv
fi

echo "[INFO] Upgrading pip..."
"$ROOT_DIR/.venv/bin/python" -m pip install --upgrade pip

echo "[INFO] Installing Python dependencies..."
"$ROOT_DIR/.venv/bin/python" -m pip install -r requirements.txt

mkdir -p logs output .browser-profile

if [[ ! -f "config/config.macos.yaml" ]]; then
  cp "config/config.macos.example.yaml" "config/config.macos.yaml"
fi

echo "[INFO] Setup complete."
echo "[INFO] Next step: bash ./start_manual_loop.sh"
