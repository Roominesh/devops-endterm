# DevOps 1 End-Term Project Report

## Page 1 — Introduction and architecture

This project implements the STDE202 DevOps 1 requirements on Ubuntu 24.04.5
running in WSL2. Browser traffic reaches Nginx, which forwards to loopback-only
Gunicorn and Flask. systemd manages the application lifecycle and Bash scripts
provide health and resource monitoring.

## Page 2 — Server preparation and deployment

The project uses a virtual environment, a `devopsapp` service account, restricted
runtime directories, environment configuration, Gunicorn and Nginx. Privileged
apt/system changes remain documented and require local sudo confirmation.

## Page 3 — Network, SSH and security

The network design exposes only Nginx ports while Gunicorn remains on loopback.
SSH hardening is guarded by key-login verification. UFW uses deny-incoming,
allow-outgoing policy with 22, 80 and 443 rules. WSL2/Windows network forwarding
must be handled separately and was not changed.

## Page 4 — Monitoring and automation

`healthcheck.sh` verifies `/health`. `monitor.sh` records disk, memory, CPU and
HTTP status with timestamped OK/WARNING/ERROR output and meaningful exit codes.
`setup.sh` is designed for Ubuntu 24.04 and `deploy.sh` restarts the systemd
service after a verified deployment.

## Page 5 — Troubleshooting

The failure exercise stops the application service, observes the unavailable
health endpoint and service journal, restores the service, and verifies the
recovery. SSH, Windows networking and WSL itself are never deliberately broken.

## Page 6 — Git, release and conclusion

The repository uses separate feature branches and meaningful commits. External
GitHub publication, pull requests and release actions await approval. The final
release target is annotated tag `v1.0`.
