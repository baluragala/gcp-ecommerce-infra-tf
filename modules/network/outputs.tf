// outputs.tf - Network module outputs

output "network_name" {
  value = google_compute_network.vpc.name
}

output "network_self_link" {
  value = google_compute_network.vpc.self_link
}

output "web_subnet_link" {
  value = google_compute_subnetwork.web_subnet.self_link
}
