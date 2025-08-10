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

module "network" {
  source  = "terraform-google-modules/network/google"
  version = "~> 9.0"

  project_id   = var.project_id
  network_name = var.name
  routing_mode = "GLOBAL"

  subnets = [{
    subnet_name           = "${var.name}-subnet"
    subnet_ip             = var.cidr
    subnet_region         = var.region
    subnet_private_access = true
  }]

  # 🔹 Rangos secundarios requeridos por GKE (VPC-native)
  secondary_ranges = {
    "${var.name}-subnet" = [
      {
        range_name    = var.pods_secondary_range_name
        ip_cidr_range = var.pods_secondary_cidr
      },
      {
        range_name    = var.services_secondary_range_name
        ip_cidr_range = var.services_secondary_cidr
      }
    ]
  }
}

# 🔸 Outputs útiles para encadenar con el módulo GKE
output "network" { value = module.network.network_self_link }
output "subnet" { value = module.network.subnets_self_links[0] }
output "pods_secondary_range_name" { value = var.pods_secondary_range_name }
output "services_secondary_range_name" { value = var.services_secondary_range_name }
