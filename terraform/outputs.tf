output "instance_ip" {
  description = "Public IP of the NGINX server"
  value       = google_compute_instance.nginx_server.network_interface[0].access_config[0].nat_ip
}

output "website_url" {
  description = "URL to access the NGINX portal"
  value       = "http://${google_compute_instance.nginx_server.network_interface[0].access_config[0].nat_ip}"
}
