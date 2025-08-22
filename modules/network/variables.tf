// variables.tf - Network module variables

variable "gcp_project_id" {
  type = string
}

variable "network_name" {
  type    = string
  default = "ecommerce-vpc"
}