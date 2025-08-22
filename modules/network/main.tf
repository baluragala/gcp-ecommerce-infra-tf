// main.tf - Network module configuration

# Create the VPC network
resource "google_compute_network" "vpc" {
  project                 = var.gcp_project_id
  name                    = var.network_name
  auto_create_subnetworks = false
  mtu                     = 1460
}

# Create a subnet for our web servers
resource "google_compute_subnetwork" "web_subnet" {
  project      = var.gcp_project_id
  name         = "${var.network_name}-web"
  ip_cidr_range = "10.0.1.0/24"
  region       = "us-central1"
  network      = google_compute_network.vpc.id
}

# Create a subnet for our private database
resource "google_compute_subnetwork" "db_subnet" {
  project       = var.gcp_project_id
  name          = "${var.network_name}-db"
  ip_cidr_range = "10.0.2.0/24"
  region        = "us-central1"
  network       = google_compute_network.vpc.id
}

# Firewall rule to allow HTTP/HTTPS and Health Checks
resource "google_compute_firewall" "allow_http_health_check" {
  project = var.gcp_project_id
  name    = "${var.network_name}-allow-http-hc"
  network = google_compute_network.vpc.name

  allow {
    protocol = "tcp"
    ports    = ["80", "443"]
  }

  # GCP health checkers use these IP ranges.
  source_ranges = ["130.211.0.0/22", "35.191.0.0/16"]
  target_tags   = ["web-server"]
}

# Allow HTTP traffic from anywhere to web-server VMs
resource "google_compute_firewall" "allow_http" {
  project = var.gcp_project_id
  name    = "${var.network_name}-allow-http"
  network = google_compute_network.vpc.name

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["web-server"]
}

# Allow HTTPS traffic from anywhere to web-server VMs
resource "google_compute_firewall" "allow_https" {
  project = var.gcp_project_id
  name    = "${var.network_name}-allow-https"
  network = google_compute_network.vpc.name

  allow {
    protocol = "tcp"
    ports    = ["443"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["web-server"]
}
