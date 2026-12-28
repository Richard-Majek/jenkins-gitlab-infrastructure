# Validation evidence and limitations

[Back to project](../README.md)

Evidence basis: private master implementation runbook (December 24, 2026), Java CI/CD closure record (December 24), and historical December 20–24 lab console outputs summarized in those records. No live server inspection was performed in preparing this public repository.

| Evidence | Status | Observed outcome |
|---|---|---|
| Agent execution | Verified in recorded build output | Dedicated agent executed pipeline; Java/javac 21.0.13.1 and Git 2.47.3 |
| GitLab webhook | Verified in recorded tests | HTTP 200; push triggered Jenkins |
| GitLab external status | Verified | External pipeline #2 passed, Jenkins build #7 succeeded |
| Compile/test/archive | Verified | Java compilation, smoke test and JAR archive |
| Agent staging access | Verified | Dedicated SSH access, writable release location and Java runtime |
| Consumer pipeline | Verified | Healthy build #14; earlier build #13 intentionally failed and rolled back to healthy build #12 |
| Staging reboot | Verified | Application service active/enabled; build #14 still active; health OK |
| LVM/XFS expansion | Reported historical infrastructure record | Root LV approximately 41.41 GiB after expansion |
| Jenkins previous isolated restore | Reported historical record | Checksummed archive and isolated restore exercise |
| Exact service configuration and current backup runs | Pending capture | No live as-built export or latest backup confirmation |
| GitLab full recovery | Pending verification | No full GitLab restore claimed |

The consumer pipeline demonstrates that the infrastructure works for the recorded lab workload; it is not proof of load capacity, high availability, zero-downtime deployment or complete disaster recovery. Build #13 was a successful recovery exercise with a failed candidate, not a successful deployment.

## Deferred evidence

- Exact running image digests, resource limits, mount mappings and original container launch definitions.
- Agent container build definition and full plugin inventory.
- Latest backup runs, separate backup collection and full GitLab restoration.
- Superseded token revocation and routine retention policies.
- Host crash/interruption recovery and long-term availability metrics.

These are documentation and validation gaps, not instructions to rebuild the working platform.
