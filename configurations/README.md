# Sanitized configuration references

[Back to project](../README.md)

These tables capture functional design rather than reproducing live configuration. Original unit files, image launch arguments, credential names, addresses and secrets are withheld.

## Jenkins Pipeline job

| Property | Sanitized recorded configuration |
|---|---|
| Definition | Pipeline script from SCM |
| SCM | GitLab Git repository |
| Branch | main |
| Script | Jenkinsfile |
| Trigger | Authenticated GitLab push webhook |
| Agent | Dedicated Linux build agent |
| Checkout credential | Separate read-only repository identity |
| Status credential | Separate project-scoped API identity |
| Deployment credential | Separate restricted staging SSH identity |
| Concurrent builds | Disabled in demonstrated Java project |

## Container and systemd design

| Service | Persistence | Lifecycle |
|---|---|---|
| Jenkins controller | Persistent Jenkins home | systemd-managed Podman container |
| GitLab | Persistent application data and configuration | systemd-managed Podman container |
| Build agent | Dedicated agent workspace | Podman agent; exact launch definition needs capture |

Exact image digests, launch commands and systemd units are not claimed. The table is not a deployable server configuration or installation recipe.

## Example source-control normalization

This rule was recorded during the Java pipeline troubleshooting; it prevents common Windows/Linux script line-ending problems in future checkouts.

```gitattributes
* text=auto
*.sh text eol=lf
Jenkinsfile text eol=lf
```

An existing incorrect CRLF file must also be normalized at its authoritative source. The rule alone does not prove an old file was repaired.
