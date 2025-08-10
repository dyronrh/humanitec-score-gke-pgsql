terraform {
  required_version = ">= 1.5.0"
  required_providers {
    google = { source = "hashicorp/google", version = "~> 5.30" }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

module "gke" {
  source  = "terraform-google-modules/kubernetes-engine/google//modules/private-cluster"
  version = "~> 33.0"

  project_id = var.project_id
  name       = "${var.name}-gke"
  region     = var.region

  network    = var.network_self_link
  subnetwork = var.subnet_self_link

  ip_range_pods     = var.ip_range_pods_name
  ip_range_services = var.ip_range_services_name

  enable_private_nodes    = true
  enable_private_endpoint = false # true si quieres que el master solo sea accesible desde la VPC
  master_ipv4_cidr_block  = "172.16.0.0/28"

  release_channel    = "REGULAR"
  kubernetes_version = null

  node_pools = [{
    name         = "default-pool"
    machine_type = var.node_type
    min_count    = 1
    max_count    = 3
    auto_upgrade = true
  }]
}

output "cluster_name" { value = module.gke.name }
output "endpoint" { value = module.gke.endpoint }
output "ca_certificate" { value = module.gke.ca_certificate }
