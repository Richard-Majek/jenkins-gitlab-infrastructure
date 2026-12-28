# Read-only infrastructure diagnostics

[Back to project](../README.md)

[`health-check.sh`](health-check.sh) is a newly authored, non-mutating diagnostic example for an authorized RHEL/Podman host. It is not an original deployed monitoring or backup automation script.

Run locally, using an account authorized to inspect the rootful Podman containers:

```bash
sudo bash scripts/health-check.sh
```

The default service/container names are examples based on the service roles. Override them on hosts that use different names:

```bash
sudo env JENKINS_CONTAINER=jenkins GITLAB_CONTAINER=gitlab AGENT_CONTAINER=linux-agent-example bash scripts/health-check.sh
```

Checks service state, container running state, disk usage and agent Java/Git tools. It does not restart services, modify containers, print environment variables, expose credentials or read raw logs. A nonzero exit indicates at least one required check failed. An active service and running container are not proof of application health. Use authorized HTTPS and pipeline checks separately.

Review output locally before sharing, since tool versions and service identifiers can be sensitive.
