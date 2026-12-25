output "yb_node_ips" {
  description = "Map of Yugabyte node instances and their private IP addresses for Ansible inventory"
  value       = { for k, inst in openstack_compute_instance_v2.yb_node : k => inst.access_ip_v4 }
}
