variable "project_id" { type = string }
variable "region" { type = string }
variable "name" {
  type    = string
  default = "platform"
}
variable "cidr" {
  type    = string
  default = "10.20.0.0/20"
}

# Rangos secundarios para GKE (ajusta a tu esquema IP)
variable "pods_secondary_cidr" {
  type    = string
  default = "10.21.0.0/16"
}
variable "services_secondary_cidr" {
  type    = string
  default = "10.22.0.0/20"
}
variable "pods_secondary_range_name" {
  type    = string
  default = "pods-range"
}
variable "services_secondary_range_name" {
  type    = string
  default = "services-range"
}
