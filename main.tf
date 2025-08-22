// main.tf - Minimal GCP infrastructure: VPC, NGINX VM with public IP, public bucket

# Create a VPC
resource "google_compute_network" "vpc" {
  name                    = "main-vpc"
  auto_create_subnetworks = true
}

# Firewall rule to allow HTTP (80) and SSH (22) to the VM from anywhere
resource "google_compute_firewall" "allow_http_ssh" {
  name        = "allow-http-ssh"
  description = "Allow HTTP (80) and SSH (22) from anywhere to nginx-server VMs"
  network     = google_compute_network.vpc.name

  allow {
    protocol = "tcp"
    ports    = ["22", "80"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["nginx-server"]
}

# Create a VM with NGINX installed and a public IP
resource "google_compute_instance" "nginx_vm" {
  name         = var.vm_name
  machine_type = "e2-micro"
  zone         = var.gcp_zone

  tags = ["nginx-server"]

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-11"
    }
  }

  network_interface {
    network = google_compute_network.vpc.id

    # Assign a public IP
    access_config {}
  }

  metadata_startup_script = <<-EOT
    #!/bin/bash
    apt-get update
    apt-get install -y nginx
    systemctl enable nginx
    systemctl start nginx
  EOT
}

# Create a bucket for public objects
resource "google_storage_bucket" "public_bucket" {
  name     = var.bucket_name
  location = var.gcp_region
  force_destroy = true

  uniform_bucket_level_access = true
}

# Allow all users to read objects in the bucket
resource "google_storage_bucket_iam_member" "public_read" {
  bucket = google_storage_bucket.public_bucket.name
  role   = "roles/storage.objectViewer"
  member = "allUsers"
}
