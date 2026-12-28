# Jenkins and GitLab CI/CD Infrastructure

**Richard Majek | Self-hosted enterprise-style infrastructure lab | December 2026**

A hands-on infrastructure engineering project establishing a self-hosted software delivery platform on Red Hat Enterprise Linux. The project integrates containerized Jenkins and GitLab, a dedicated Linux build agent, restricted HTTPS access, persistent storage, systemd service management, and backup and recovery practices.

[Professional portfolio](https://richardmajek.com) · [LinkedIn](https://www.linkedin.com/in/richardmajek) · [NGINX reverse proxy](https://github.com/Richard-Majek/nginx-reverse-proxy) · [Zabbix infrastructure monitoring](https://github.com/Richard-Majek/zabbix-infrastructure-monitoring)

## Project at a glance

| Area | Implementation |
|---|---|
| Platform | RHEL 8.10 on VMware infrastructure |
| Container runtime | Podman; rootful container host |
| Source control | Self-hosted GitLab Community Edition |
| CI/CD orchestration | Jenkins controller and dedicated Linux build agent |
| Agent tooling | Java 21, Git, SSH/SCP and Bash |
| Integration | Authenticated GitLab push webhook, SCM checkout and external commit-status reporting |
| Access | NGINX HTTPS reverse proxy; administrative interfaces restricted to authorized access |
| Persistence | Persistent application data; systemd-managed containers |
| Storage | LVM logical volume expansion and online XFS growth |
| Recovery | Earlier Jenkins checksum-backed archive and isolated restore exercise documented; current full-stack DR not yet verified |

The infrastructure is an independent lab, not an employer production system. Historical versions and settings are documentation of the implementation, not a recommendation for new production installations.

## Architecture

```mermaid
flowchart LR
  U["Authorized engineer"] -->|HTTPS| N["NGINX reverse proxy"]
  subgraph Host["RHEL / Podman host"]
    G["GitLab"]
    J["Jenkins controller"]
    A["Dedicated Linux build agent"]
    P[("Persistent service data")]
    G -->|Authenticated push webhook| J
    J -->|Schedule build| A
    A -->|HTTPS Git checkout| G
    J -->|Commit status API| G
    G --- P
    J --- P
  end
  N --> G
  N --> J
  A -->|Verified artifact via SSH| S["Separate RHEL staging VM"]
  P -->|Jenkins backup| B["Backup archive / isolated recovery"]
```

GitLab stores code and emits push events. Jenkins coordinates the workload, while the agent executes builds outside the controller process. The staging VM runs packaged artifacts separately from the build environment.

## Implementation highlights

- Established containerized Jenkins and GitLab services on a RHEL host using Podman and persistent data.
- Configured a dedicated Linux build agent with Java 21, Git and SSH tooling.
- Integrated GitLab repository checkout, authenticated webhooks and Jenkins-to-GitLab status updates.
- Resolved webhook configuration and API authorization failures without widening the repository checkout credential.
- Integrated the CI/CD stack with a restricted NGINX HTTPS gateway and resolved internal name-resolution issues.
- Expanded virtual disk capacity and grew the root XFS filesystem through LVM.
- Documented earlier Jenkins backup integrity and isolated restore testing; separated verified current pipeline results from pending full-stack recovery evidence.

## Recorded validation

| Check | Recorded result |
|---|---|
| Build agent identity and tools | Dedicated agent executed as the Jenkins service user; Java/javac 21.0.13.1 and Git 2.47.3 observed |
| Authenticated push webhook | HTTP 200; GitLab push triggered Jenkins automatically |
| External commit-status integration | GitLab external pipeline #2 passed; Jenkins build #7 succeeded |
| Agent build execution | Java compile and smoke test passed; executable JAR archived |
| Staging access | SSH test confirmed dedicated deployment identity, Java runtime and writable release directory |
| End-to-end consumer workload | Healthy Jenkins build #14 deployed successfully; controlled recovery test documented separately |
| Host storage expansion | Earlier record reports virtual disk ~53.7 GB and root LV ~41.41 GiB following expansion |
| Jenkins backup/recovery | Earlier isolated restore exercise recorded; exact current backup coverage requires verification |

These are historical lab observations, not continuous uptime measurements, independent audit results or a production SLA. Exact container launch definitions, current full-stack backup coverage and GitLab disaster recovery remain pending capture or verification.

## Explore the project

- [Architecture and service responsibilities](architecture/README.md)
- [Implementation and troubleshooting](documentation/implementation.md)
- [Storage, backup and recovery](documentation/storage-and-recovery.md)
- [Security and access boundaries](documentation/security.md)
- [Validation evidence and limitations](documentation/validation.md)
- [Sanitized configuration references](configurations/README.md)
- [Read-only infrastructure diagnostic example](scripts/README.md)
- [Screenshot publication checklist](screenshots/README.md)

## Security and scope

Internal host addresses, live administrative URLs, real credential identifiers, secrets, original service definitions, raw logs and backup archives are deliberately omitted. The private technical runbooks remain authoritative. Included diagnostic code is a newly prepared example, not an assertion that this exact script was used during the implementation.

The Java application deployment and website delivery pipelines are distinct projects that use this infrastructure. This repository focuses on the platform itself.
