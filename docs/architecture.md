# Architecture

```mermaid
flowchart LR
    Browser["Browser"] -->|"HTTP/HTTPS"| Nginx["Nginx"]
    Nginx -->|"127.0.0.1:8000"| Gunicorn["Gunicorn"]
    Gunicorn --> Flask["Flask Application"]
    Flask --> Home["/"]
    Flask --> Health["/health"]
    Flask --> Info["/info"]
    Systemd["systemd"] -. manages/restarts .-> Gunicorn
    Devopsapp["devopsapp"] -. non-root execution .-> Gunicorn
    Monitor["monitor.sh"] -. writes .-> Logs["logs/monitor.log"]
    Healthcheck["healthcheck.sh"] -. probes .-> Health
```

Gunicorn is the application server and is not exposed publicly. Nginx receives
browser traffic and forwards to loopback. systemd owns the Gunicorn lifecycle
and restarts it on failure.
