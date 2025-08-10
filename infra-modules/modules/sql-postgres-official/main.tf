terraform {
  required_version = ">= 1.5.0"
  required_providers {
    google = { source = "hashicorp/google", version = "~> 5.30" }
    random = { source = "hashicorp/random", version = "~> 3.6" }
  }
}
provider "google" { 
  project = var.project_id 
  region = var.region 
  }

resource "random_password" "db" { 
  length = 24 
  special = true 
  }

module "postgres" {
  source  = "terraform-google-modules/sql-db/google//modules/postgresql"
  version = "~> 13.0"
  project_id       = var.project_id
  name             = var.name
  database_version = "POSTGRES_14"
  region           = var.region
  tier             = var.tier
  deletion_protection = false
  user_name        = var.user_name
  user_password    = random_password.db.result
  availability_type = "ZONAL"
  zone = var.zone
  disk_size        = 20
  ip_configuration = {
    ipv4_enabled    = false
    private_network = var.network_self_link
    require_ssl     = false
  }
  db_name = var.db_name
}
output "host"     { value = module.postgres.private_ip_address }
output "port"     { value = 5432 }
output "name"     { value = var.db_name }
output "username" { value = var.user_name }
output "password" { value = random_password.db.result }
