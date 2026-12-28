# Architecture and service responsibilities

[Back to project](../README.md)

## Logical components

| Component | Role | Boundary |
|---|---|---|
| RHEL / VMware host | Compute, container runtime, storage and host service lifecycle | Private lab |
| GitLab CE | Source control, project permission model, push events and commit statuses | Authorized engineering access |
| Jenkins controller | Orchestrates pipelines, credentials, build history and artifacts | Authorized engineering access |
| Linux agent | Compiles, tests and packages source; connects to staging for deployment | Agent container, distinct from controller |
| NGINX | HTTPS ingress and application routing | Administrative interfaces restricted |
| RHEL staging VM | Runs the built application and validates health separately from CI | Private lab |
| Backup storage | Retains Jenkins archive data for recovery exercises | Restricted, never published |

## Data flows

```mermaid
sequenceDiagram
    actor Engineer
    participant GitLab
    participant Jenkins
    participant Agent
    participant Staging
    Engineer->>GitLab: Push approved source
    GitLab->>Jenkins: Authenticated webhook
    Jenkins->>Agent: Schedule pipeline
    Agent->>GitLab: Retrieve source with checkout credential
    Jenkins->>GitLab: Report running status
    Agent->>Agent: Compile, test, package
    Agent->>Staging: Transfer verified artifact
    Staging-->>Agent: Health-check result
    Agent-->>Jenkins: Completion result
    Jenkins->>GitLab: Report final status
```

Control-plane traffic and application runtime are distinct. The controller and GitLab share a container host; the dedicated build agent is a separate container, not a separate physical server. The staging VM is independent of the controller. The design is not highly available and the shared host remains a single failure domain.

## Design choices

- Run software delivery platform services in containers for manageable lifecycle and persistent state.
- Delegate build work to a dedicated agent instead of consuming controller executors.
- Separate SCM checkout, API status reporting and deployment identities so a build does not use a general-purpose admin credential.
- Route authorized management access through HTTPS rather than advertising direct application ports.
- Treat backups and application rollback as different recovery concerns: restoring CI service state is distinct from reverting a failed application release.
