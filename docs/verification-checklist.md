# Final Verification Checklist

## Completed locally

- [x] Ubuntu and WSL2 environment inspected
- [x] Existing devopsapp account detected
- [x] Project structure created
- [x] Flask routes `/`, `/health` and `/info` implemented
- [x] Python virtual environment created
- [x] Flask dependencies and Gunicorn installed locally
- [x] Gunicorn tested on loopback port 8000
- [x] pytest passed
- [x] shell syntax passed
- [x] monitoring and health scripts passed
- [x] controlled stop/recovery exercise completed
- [x] monitoring log generated
- [x] Git history and feature branches created
- [x] genuine merge conflict resolved
- [x] report PDF generated

## Pending privileged verification

- [ ] apt package installation finalized
- [ ] service-user ownership under `/opt/devops-endterm`
- [ ] systemd service enabled
- [ ] Nginx installed at port 80
- [ ] SSH key login verified
- [ ] password login disabled safely
- [ ] root SSH login disabled
- [ ] UFW rules enabled

## Pending external GitHub verification

- [x] repository created under the user's account
- [x] feature branches pushed
- [x] pull requests created and merged
- [x] annotated v1.0 tag pushed
- [x] GitHub Release published

Repository: https://github.com/Roominesh/devops-endterm

Pull requests:

- https://github.com/Roominesh/devops-endterm/pull/1
- https://github.com/Roominesh/devops-endterm/pull/2

Release: https://github.com/Roominesh/devops-endterm/releases/tag/v1.0
