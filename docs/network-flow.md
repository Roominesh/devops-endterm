# Network Flow

1. The browser resolves the host name or uses `127.0.0.1`.
2. HTTP arrives on Nginx port 80.
3. Nginx adds standard proxy headers and forwards to `127.0.0.1:8000`.
4. Gunicorn executes Flask.
5. Flask returns HTML or JSON.
6. `/health` is also used by monitoring.

Gunicorn must remain loopback-only. UFW may allow SSH 22, HTTP 80 and HTTPS 443,
but WSL2 cannot ensure the Windows host opens or forwards a port. Windows
Firewall or port forwarding changes are not performed without approval.
