#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="${PROJECT_DIR:-/home/roominesh/devops-endterm}"
INSTALL_DIR="${INSTALL_DIR:-/opt/devops-endterm}"

if [[ ! -d "$PROJECT_DIR/.venv" ]]; then
  echo "Error: virtual environment missing: $PROJECT_DIR/.venv" >&2
  exit 2
fi

if command -v sudo >/dev/null 2>&1; then
  sudo -A install -d -o devopsapp -g devopsapp "$INSTALL_DIR"
  sudo -A rsync -a --delete --exclude='.git' --exclude='.venv' "$PROJECT_DIR/" "$INSTALL_DIR/"
  sudo -A install -d -o devopsapp -g devopsapp "$INSTALL_DIR/.venv"
  sudo -A rsync -a --delete "$PROJECT_DIR/.venv/" "$INSTALL_DIR/.venv/"
  sudo -A systemctl restart devops-app.service
  sudo -A systemctl is-active --quiet devops-app.service
else
  echo "Error: sudo is unavailable" >&2
  exit 3
fi

echo "Deployment completed"
