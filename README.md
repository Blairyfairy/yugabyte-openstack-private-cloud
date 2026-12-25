# Multi-Region YugabyteDB Cluster on OpenStack/VMware Private Cloud

This repository automates the end-to-end deployment of a highly available, synchronous multi-region **YugabyteDB** cluster across an OpenStack private cloud environment (backed by VMware vCenter/ESXi datastores).

## Architecture & Failover Strategy
* **Topology:** 3-Region Synchronous Deployment (Replication Factor = 3).
* **Fault Tolerance:** Survives the total loss of an entire region or data center facility without data loss ($RPO = 0$, high availability with automatic Raft leader failover).
* **Division of Labor:**
  * **Terraform:** Provisions immutable infrastructure—OpenStack Neutron networks, routers, security groups, Cinder persistent volumes, and Nova instances across multiple OpenStack regions/availability zones.
  * **Ansible:** Handles mutable configuration—OS performance tuning (transparent huge pages, limits, sysctl), package management, YugabyteDB binary deployment, and multi-region cluster configuration flags (`--cloud_location`).

---

## Prerequisites
* OpenStack CLI credentials configured (`OS_AUTH_URL`, `OS_PROJECT_ID`, etc.).
* Terraform (v1.5+) and Ansible (v2.15+).
* Base cloud-init compatible Ubuntu 22.04 LTS image uploaded to OpenStack Glance.
