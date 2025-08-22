// outputs.tf - Outputs for the minimal GCP infrastructure

output "nginx_vm_public_ip" {
  description = "The public IP address of the NGINX VM"
  value       = google_compute_instance.nginx_vm.network_interface[0].access_config[0].nat_ip
}

output "bucket_name" {
  description = "The name of the public storage bucket"
  value       = google_storage_bucket.public_bucket.name
}

output "bucket_public_url" {
  description = "Public URL prefix for objects in the bucket"
  value       = "https://storage.googleapis.com/${google_storage_bucket.public_bucket.name}/"
}
