# DevOps 1 End-Term Project

**Student environment:** Ubuntu 24.04.5 LTS, WSL2, VS Code

This repository implements the STDE202 DevOps 1 end-term project: a Flask web
application served by Gunicorn, placed behind Nginx, managed by systemd,
monitored by Bash scripts, and controlled with Git/GitHub.

## Objective

Prepare a Linux host, deploy an application, restrict network exposure, automate
operations, and document evidence suitable for a university viva.

## Architecture

```mermaid
flowchart LR
    Browser["Browser / curl"] -->|"HTTP/HTTPS"| Nginx["Nginx :80/:443"]
    Nginx -->|"127.0.0.1:8000"| Gunicorn["Gunicorn"]
    Gunicorn --> Flask["Flask Application"]
    Flask --> Health["/health"]
    Systemd["systemd"] -. manages/restarts .-> Gunicorn
    Devopsapp["devopsapp service user"] -. runs .-> Gunicorn
    Monitor["monitor.sh / healthcheck.sh"] -. logs .-> Logs["logs/"]
```

## Directory structure

```text
devops-endterm/
├── app/
├── config/
├── scripts/
├── systemd/
├── docs/
├── logs/
├── tests/
├── .gitignore
├── README.md
└── LICENSE
```

## Installation

```bash
cd /home/roominesh/devops-endterm
python3 -m virtualenv .venv
.venv/bin/python -m pip install -r app/requirements.txt
```

With sudo available, the reproducible setup is:

```bash
sudo -A scripts/setup.sh
```

The setup script installs packages, creates `devopsapp`, installs the application
under `/opt/devops-endterm`, creates configuration, and enables systemd/Nginx.

## Application commands

```bash
.venv/bin/gunicorn --config config/gunicorn.conf.py app.app:app
curl -i http://127.0.0.1:8000/
curl -i http://127.0.0.1:8000/health
curl -i http://127.0.0.1:8000/info
```

Systemd commands, where enabled:

```bash
sudo -A systemctl status devops-app.service
sudo -A systemctl restart devops-app.service
sudo -A journalctl -u devops-app.service -f
```

## Nginx

The supplied site configuration listens on IPv4/IPv6 port 80 and proxies to the
loopback-only Gunicorn listener. Before deployment:

```bash
sudo -A nginx -t
sudo -A systemctl reload nginx
```

## Security

- Gunicorn binds only to `127.0.0.1:8000`.
- The systemd unit declares `devopsapp` as the service user.
- Environment values are externalized to `/etc/devops-endterm/app.env`.
- No private keys, passwords, tokens or `.env` files are committed.
- UFW should default deny incoming and allow outgoing, with SSH/HTTP/HTTPS rules.
- SSH changes must happen only after key login is confirmed in a separate session.
- Password and root SSH login should be disabled only after validation.

### WSL2 limitations

WSL2 does not provide traditional cloud VM behavior: systemd support depends on
the WSL image/configuration, ports are bridged by Windows networking, and UFW
does not replace Windows Firewall rules. A public certificate requires a
reachable DNS name and public port forwarding; a local self-signed certificate
is used for testing only. No Windows Firewall change or public exposure was made.

## Monitoring

```bash
HEALTH_URL=http://127.0.0.1:8000/health bash scripts/healthcheck.sh
DISK_WARN=80 MEM_WARN=80 CPU_WARN=80 \
  HEALTH_URL=http://127.0.0.1:8000/health bash scripts/monitor.sh
```

The monitor logs timestamped OK/WARNING/ERROR records and uses exit codes:
0 for success, 1 for warning, 2 for monitoring error. It combines direct
`/health` HTTP validation with disk, memory and CPU thresholds. A health or
application failure returns exit code 2; resource threshold warnings return 1.

## Testing

```bash
.venv/bin/python -m pytest -q
bash -n scripts/setup.sh scripts/monitor.sh scripts/healthcheck.sh scripts/deploy.sh
```

## Verification commands

```bash
python3 --version
systemctl is-system-running
ss -tulnp
sudo -A ufw status verbose
sudo -A nginx -t
curl -i http://127.0.0.1:8000/health
git --no-pager log --oneline --decorate --graph --all
```

## Git workflow

Development uses `feature/monitoring-system` and `feature/health-check`.
The published repository is https://github.com/Roominesh/devops-endterm.
Feature pull requests:

- https://github.com/Roominesh/devops-endterm/pull/1
- https://github.com/Roominesh/devops-endterm/pull/2

## Troubleshooting

See [docs/troubleshooting.md](docs/troubleshooting.md).

## Evidence

Screenshots and command outputs belong in
[docs/evidence/](docs/evidence/). The project does not claim privileged or
network tests passed unless they were actually executed.
