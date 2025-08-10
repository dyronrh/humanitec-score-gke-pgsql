variable "project_id" { type = string }
variable "region" { type = string }
variable "zone" { type = string }
variable "name" { 
    type = string  
    default = "app-db" 
    }
variable "tier" {
     type = string  
     default = "db-custom-2-7680"
      }
variable "db_name" { 
    type = string  
    default = "app" 
    }
variable "user_name" { 
    type = string  
    default = "app_user" 
    }
variable "network_self_link" { type = string }
