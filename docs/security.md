# Security

## Least privilege

The application is configured to run as `devopsapp`, not root. Runtime code and
virtual environment ownership should be restricted to the service user, with
configuration readable only by root where secrets are present.

## SSH

1. Generate a key without overwriting an existing key.
2. Install the public key in `~/.ssh/authorized_keys`.
3. Test key login in a separate terminal.
4. Validate `sshd -t`.
5. Disable password login and root login only after key access is proven.
6. Keep an existing terminal open during restart.

This project does not modify SSH automatically or require password disclosure.
