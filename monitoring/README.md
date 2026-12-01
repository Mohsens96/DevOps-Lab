# Monitoring exercise

Start the local Nginx demo with Docker Compose. Run `bash scripts/check-http.sh` from the repository root to verify HTTP availability.

For Zabbix, a local agent can monitor service availability using the built-in HTTP checks or a web scenario targeting the demo URL. The monitoring host must be able to reach that URL; the default container port is bound to loopback only. No actual Zabbix deployment or production monitoring is claimed here.

Observe the check result with the container running and after stopping it with `docker compose stop` from the docker directory. Restart it with `docker compose start`. This is a local exercise, not a production alerting configuration.
