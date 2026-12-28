# Storage, backup and recovery

[Back to project](../README.md)

## Storage expansion

The earlier project record reports that the virtual disk was grown to approximately 53.7 GB. The LVM physical volume was resized to about 48.41 GiB, the root logical volume extended by 25 GiB to about 41.41 GiB, and XFS grown to use the new allocation. These approximate values are historical, not a current capacity measurement.

The logical sequence was hypervisor disk expansion, partition/PV growth, LV expansion and filesystem growth. The recorded commands included `pvresize`, `lvextend` and `xfs_growfs`. They are not a command sequence to replay against the live host.

Read-only inventory examples:

```bash
lsblk
sudo pvs
sudo vgs
sudo lvs
df -hT /
```

## Backup and restore

An earlier December 20 Jenkins backup archive had a matching checksum and a reported isolated restoration exercise using a temporary volume/container. Scheduled backup and separate collection were recorded, but latest successful runs and current coverage of all service data have not been verified in this case study.

An appropriate recovery validation procedure is:

1. Identify a backup and expected checksum privately.
2. Verify integrity without modifying the live service.
3. Restore to isolated test storage.
4. Use compatible application versions and keep recovery instances away from production traffic.
5. Validate relevant jobs, configuration and credential recovery securely.
6. Record results, scope, date and limitations.

Jenkins home backups and complete GitLab data/configuration backups are separate requirements. No full GitLab restore or current complete combined-stack recovery is claimed. A checksum establishes file integrity, not application recoverability. Original backups, encryption keys, credentials and actual backup paths are excluded.
