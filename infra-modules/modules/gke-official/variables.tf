variable "project_id" { type = string }
variable "region" { type = string }
variable "name" {
  type    = string
  default = "platform"
}
variable "network_self_link" { type = string }
variable "subnet_self_link" { type = string }
variable "node_type" {
  type    = string
  default = "e2-standard-4"
}
variable "ip_range_pods_name" { type = string }
variable "ip_range_services_name" { type = string }