# Genuine Screenshot Capture Guide

Capture these screenshots from the actual terminal/VS Code/browser. Do not use
generated or edited images.

1. Ubuntu version and kernel: `cat /etc/os-release`, `uname -a`
2. package installation: `dpkg-query` package status
3. service user and permissions: `getent passwd devopsapp`, `stat`
4. project structure: `tree` or `find`
5. Gunicorn and health response: curl and `ss -ltnp`
6. systemd status and logs when sudo/systemd are available
7. Nginx config and `nginx -t`
8. SSH effective settings and key login test
9. UFW verbose status and network commands
10. monitor output and log file
11. Git graph, branches and conflict resolution
12. GitHub PR and release pages after external approval

Save PNG files in the matching numbered evidence directory using descriptive
lowercase names, for example `02-gunicorn-health.png`.
