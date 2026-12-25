terraform {
  required_version = ">= 1.5.0"
  required_providers {
    openstack = {
      source  = "terraform-provider-openstack/openstack"
      version = "~> 1.53.0"
    }
  }
}

provider "openstack" {
  # Uses standard OS_ environment variables
}

resource "openstack_networking_secgroup_v2" "yb_secgroup" {
  name        = "yb-cluster-secgroup"
  description = "Security group for YugabyteDB multi-region cluster nodes"
}

resource "openstack_networking_secgroup_rule_v2" "ssh" {
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "tcp"
  port_range_min    = 22
  port_range_max    = 22
  security_group_id = openstack_networking_secgroup_v2.yb_secgroup.id
}

resource "openstack_networking_secgroup_rule_v2" "yb_internal_mesh" {
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "tcp"
  port_range_min    = 5000
  port_range_max    = 10000
  security_group_id = openstack_networking_secgroup_v2.yb_secgroup.id
}

resource "openstack_networking_network_v2" "yb_net" {
  for_each = var.regions
  name     = "yb-net-${each.key}"
}

resource "openstack_networking_subnet_v2" "yb_subnet" {
  for_each   = var.regions
  network_id = openstack_networking_network_v2.yb_net[each.key].id
  cidr       = each.value.network_cidr
  ip_version = 4
}

resource "openstack_compute_instance_v2" "yb_node" {
  for_each          = var.regions
  name              = "yb-node-${each.key}"
  image_name        = var.image_name
  flavor_name       = var.flavor_name
  key_pair          = var.ssh_key_name
  availability_zone = each.value.availability_zone
  security_groups   = [openstack_networking_secgroup_v2.yb_secgroup.name]

  network {
    uuid = openstack_networking_network_v2.yb_net[each.key].id
  }
}
