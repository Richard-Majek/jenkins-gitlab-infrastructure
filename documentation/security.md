# Security and access boundaries

[Back to project](../README.md)

| Control | Purpose |
|---|---|
| Restricted NGINX HTTPS administration | Protect management interfaces and avoid unnecessary direct public access |
| Authenticated GitLab webhook | Allow authorized source events to trigger pipelines |
| Separate checkout and status-reporting credentials | Distinguish repository read access from an API write operation |
| Dedicated deployment identity | Limit staging access to what the deployment requires |
| Pinned SSH host key | Verify the expected staging host rather than disabling host verification |
| Narrow service permissions on staging | Permit required application operations without general administrative access |
| Persistent state and isolated recovery procedure | Preserve service data and test restoration away from live services |

The recorded status-reporting credential required a project-level Maintainer role for the protected-branch scenario. This is a historical lab result, not a claim that this role is the minimum universally required. Verify current permissions and retire superseded tokens as appropriate. Revocation of the earlier token remains unverified.

The public case study omits live management subdomains, private addressing, raw environment variables, host configuration, credentials, certificates, private keys, unredacted logs, raw service definitions and backup contents. Inspect actual logs privately. Do not enable public access simply to show recruiters the stack.

A container image or an HTTPS certificate alone does not establish platform security. Patch status, service access restrictions and recovery capability require ongoing review.
