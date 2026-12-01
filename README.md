# DevOps-Lab
Hands-on Linux, Docker, monitoring and infrastructure automation projects.

## Purpose

A personal learning lab with reproducible examples for practicing infrastructure automation. These examples are not production deployments.

## Docker

Requires Docker and the Compose plugin.

```bash
cd docker
docker compose up -d
docker compose ps
curl http://127.0.0.1:8080/
```

The service is bound to the local machine. Use `docker compose stop` to stop it.

## Bash automation

From the repository root, on Linux with GNU coreutils, tar and curl:

```bash
bash scripts/check-http.sh
mkdir -p /tmp/devops-lab-sample
echo demo > /tmp/devops-lab-sample/example.txt
bash scripts/backup.sh /tmp/devops-lab-sample /tmp/devops-lab-backups
```

The backup script creates a unique archive, validates its readability and prints a SHA-256 checksum. It does not implement retention or a restore workflow.

## Ansible

With Ansible installed:

```bash
ansible-playbook -i ansible/inventory.ini ansible/playbook.yml --check
ansible-playbook -i ansible/inventory.ini ansible/playbook.yml
```

This local exercise manages a directory and example configuration in the user's home directory.

## Monitoring

See [monitoring notes](monitoring/README.md) for a local HTTP availability exercise and suggested Zabbix integration.

## Validation status

These examples were prepared for hands-on practice. Docker and Ansible execution have not yet been verified in a live lab environment.
