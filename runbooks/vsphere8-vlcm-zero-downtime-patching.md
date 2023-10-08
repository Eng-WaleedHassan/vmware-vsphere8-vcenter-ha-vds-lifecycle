# VMware vSphere 8 Zero-Downtime vLCM Patching SOP

1. Take native vCenter file-based backup via VAMI (:5480) + Veeam config backup.
2. Run `Audit-vSphere8ClusterAndSecurity.ps1` and remove stale snapshots before remediation.
3. Stage vLCM Single Image (ESXi 8.0 U3 + Vendor Add-on) and remediate cluster with DRS Fully Automated.
