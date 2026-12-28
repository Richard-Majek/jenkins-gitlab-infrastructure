# Implementation and troubleshooting

[Back to project](../README.md)

## 1. Host and service platform

The December 2026 infrastructure record describes a VMware-backed RHEL 8.10 host running rootful Podman. Jenkins was installed as a container with persistent home data. GitLab CE was installed separately with persistent service paths; legacy GitLab data was retained. Both services were integrated into systemd-managed container units. Exact original launch commands, complete live unit definitions, image digests and volume mappings were not preserved in the public evidence.

## 2. Dedicated agent

The agent was configured to execute builds rather than run them directly on the controller. Earlier records report an inbound WebSocket agent, one executor and zero controller executors; build logs verified that the separate agent actually ran the Java workload. Java and javac 21.0.13.1, Git 2.47.3 and required SSH tooling were observed.

## 3. HTTPS and source connectivity

The services were integrated with the existing NGINX reverse proxy. Internal DNS/hairpin routing problems were handled with internal name-resolution configuration. Verification considered direct service response, hostname resolution and HTTPS access separately. The gateway project documents TLS and access boundaries; direct public administration is not a project requirement.

## 4. GitLab integration

The final test job used a pipeline definition from SCM, the main branch, an authenticated GitLab push trigger, a dedicated checkout credential, a separate project-scoped status-reporting credential and the dedicated Linux agent. GitLab received Jenkins running/final commit statuses. The deployment credential was distinct and only available during the deployment step.

## 5. Troubleshooting cases

| Symptom | Diagnostic approach | Recorded resolution |
|---|---|---|
| Webhook URL rejected or branch filter warning | Check trigger endpoint role versus repository URL, confirm main exists | Correct endpoint configured; HTTP 200 webhook test and automatic builds |
| GitLab status API HTTP 403 | Separate connectivity, authentication and authorization; inspect protected branch rules and credential scope | Dedicated project-scoped API credential with sufficient role; GitLab external job passed |
| Git executable warning | Verify actual controller and agent Git paths and checkout | Git executable present; checkout succeeded; nonblocking configured-tool warning deferred |
| Internal service hostname fails | Compare direct local response, name resolution and HTTPS route | Internal name-resolution handling recorded; live settings remain private |
| Host disk capacity constraint | Inspect virtual disk, partition, PV, VG, LV and mounted filesystem | Earlier expansion and XFS growth recorded; see storage document |
| Build script fails before deploy | Inspect actual checked-out script for CRLF line endings | Corrected source-controlled LF endings; subsequent pipeline passed |

The case study intentionally does not reproduce sensitive terminal logs or private endpoints. It documents the problem-solving process and the known results rather than inventing missing install steps.

## Operational lesson

Check the lowest relevant layer first (host, container, service, routing, authentication, authorization, or pipeline). Avoid restarting healthy services or rebuilding containers before diagnosing the actual failure.
