variable "regions" {
  type = map(object({
    region_name   = string
    availability_zone = string
    network_cidr  = string
  }))
  default = {
    region_east = {
      region_name       = "RegionOne"
      availability_zone = "zone-east"
      network_cidr      = "10.101.0.0/24"
    }
    region_central = {
      region_name       = "RegionOne"
      availability_zone = "zone-central"
      network_cidr      = "10.102.0.0/24"
    }
    region_west = {
      region_name       = "RegionOne"
      availability_zone = "zone-west"
      network_cidr      = "10.103.0.0/24"
    }
  }
}

variable "flavor_name" {
  type    = string
  default = "yb.standard.4xlarge"
}

variable "image_name" {
  type    = string
  default = "ubuntu-22.04-server-cloudimg"
}

variable "ssh_key_name" {
  type    = string
  default = "yugabyte-ssh-key"
}
