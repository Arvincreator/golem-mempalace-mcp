#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VENV_DIR="${ROOT_DIR}/.venv"
PYTHON_BIN=""

if command -v python3 >/dev/null 2>&1; then
  PYTHON_BIN="$(command -v python3)"
else
  echo "[ERROR] python3 not found. Please install Python 3.10+ first."
  exit 1
fi

echo "[INFO] Using Python: ${PYTHON_BIN}"
echo "[INFO] Creating venv at ${VENV_DIR}"
"${PYTHON_BIN}" -m venv "${VENV_DIR}"

echo "[INFO] Upgrading pip/setuptools/wheel"
"${VENV_DIR}/bin/python" -m pip install --upgrade pip setuptools wheel

echo "[INFO] Installing dependencies"
"${VENV_DIR}/bin/pip" install -r "${ROOT_DIR}/requirements.txt"

echo "[DONE] MemPalace MCP installed."
echo "[NEXT] Dashboard MCP settings:"
echo "  Name: mempalace"
echo "  Command: python3"
echo "  Args: -m mempalace.mcp_server"
echo "  PATH=${VENV_DIR}/bin:/usr/bin:/bin"
echo "  PYTHONPATH=${ROOT_DIR}"
