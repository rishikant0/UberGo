# UberGo - Ansible

This directory contains the Ansible automation setup for the UberGo DevOps project.

## What Ansible does

- Connects to an Ubuntu server using SSH.
- Updates the APT package cache.
- Installs Git, cURL, CA certificates, and Unzip.
- Verifies software installations.
- Uses sudo for administrative tasks.

## Environment

- Ansible Core: 2.21.5
- Managed Server: Ubuntu 24.04
- Connection: SSH
- Authentication: Ed25519 SSH key

## Testing

- SSH connectivity: Successful
- Playbook syntax check: Passed
- Playbook execution: Successful
- Idempotency: Passed

## Security

Private SSH keys and application secrets must never be committed to Git.
