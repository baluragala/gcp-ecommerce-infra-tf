// variables.tf - Input variables for the project

variable "gcp_project_id" {
  description = "The GCP project ID to deploy resources into"
  type        = string
}

variable "gcp_region" {
  description = "The GCP region to deploy resources into"
  type        = string
  default     = "us-central1"
}

variable "gcp_zone" {
  description = "The GCP zone to deploy resources into"
  type        = string
  default     = "us-central1-a"
}

variable "vm_name" {
  description = "Name of the NGINX VM"
  type        = string
  default     = "nginx-vm"
}

variable "bucket_name" {
  description = "Name of the public storage bucket"
  type        = string
  default     = "ug-bucket-xxj12"
}
