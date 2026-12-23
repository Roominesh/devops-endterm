#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="${PROJECT_DIR:-/home/roominesh/devops-endterm}"
INSTALL_DIR="${INSTALL_DIR:-/opt/devops-endterm}"

if [[ $EUID -ne 0 ]]; then
  echo "This setup must be run with sudo: sudo -A $0"
  exit 1
fi

if [[ ! -r /etc/os-release ]]; then
  echo "Error: cannot identify this operating system" >&2
  exit 2
fi

. /etc/os-release
if [[ "$ID" != "ubuntu" ]]; then
  echo "Error: this setup currently supports Ubuntu only" >&2
  exit 2
fi

apt-get update
DEBIAN_FRONTEND=noninteractive apt-get install -y \
  python3 python3-pip python3-venv nginx git curl wget ufw openssh-server \
  dnsutils iproute2 rsync

if ! id devopsapp >/dev/null 2>&1; then
  useradd --system --home "$INSTALL_DIR" --shell /usr/sbin/nologin devopsapp
fi

install -d -o devopsapp -g devopsapp -m 0755 "$INSTALL_DIR" /var/log/devops-endterm
rsync -a --delete --exclude='.git' --exclude='.venv' "$PROJECT_DIR/" "$INSTALL_DIR/"
install -d -o devopsapp -g devopsapp -m 0755 "$INSTALL_DIR/.venv"

if [[ -x "$PROJECT_DIR/.venv/bin/python" ]]; then
  rsync -a --delete "$PROJECT_DIR/.venv/" "$INSTALL_DIR/.venv/"
fi

install -d -m 0755 /etc/devops-endterm
install -m 0600 -o root -g root "$PROJECT_DIR/config/app.env.example" /etc/devops-endterm/app.env
install -m 0644 "$PROJECT_DIR/config/nginx/devops-endterm.conf" /etc/nginx/sites-available/devops-endterm
ln -sfn /etc/nginx/sites-available/devops-endterm /etc/nginx/sites-enabled/devops-endterm
install -m 0644 "$PROJECT_DIR/systemd/devops-app.service" /etc/systemd/system/devops-app.service

nginx -t
systemctl daemon-reload
systemctl enable --now devops-app.service nginx
systemctl reload nginx

echo "Setup complete for $PRETTY_NAME"
