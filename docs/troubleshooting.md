# Troubleshooting

## Safe failure experiment

To introduce a reversible application failure:

```bash
sudo -A systemctl stop devops-app.service
curl -i --max-time 5 http://127.0.0.1:8000/health
sudo -A journalctl -u devops-app.service --since "-5 minutes"
sudo -A systemctl start devops-app.service
curl -i http://127.0.0.1/health
```

No SSH or Windows networking should be changed during troubleshooting.

## Diagnosis procedure

1. Check the service status and journal.
2. Check the Gunicorn port with `ss`.
3. Test Gunicorn directly.
4. Test Nginx with `nginx -t` and `curl`.
5. Apply the smallest fix.
6. Restart/reload and verify recovery.

## Common symptoms

| Symptom | Check |
|---|---|
| 502 Bad Gateway | systemd status, Gunicorn port, journal |
| connection refused | service state and listener |
| Nginx config error | `nginx -t` and error log |
| health warning | curl health directly and through Nginx |
