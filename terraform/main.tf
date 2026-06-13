terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
  zone    = var.zone
}

# ── Firewall: allow SSH + HTTP ──────────────────────────────────
resource "google_compute_firewall" "allow_ssh_http" {
  name    = "cse632-allow-ssh-http"
  network = "default"

  allow {
    protocol = "tcp"
    ports    = ["22", "80", "30080"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["cse632-nginx"]
}

# ── GCE Instance ────────────────────────────────────────────────
resource "google_compute_instance" "nginx_server" {
  name         = "cse632-nginx-server"
  machine_type = var.machine_type
  zone         = var.zone
  tags         = ["cse632-nginx"]

  boot_disk {
    initialize_params {
      image = "ubuntu-os-cloud/ubuntu-2204-lts"
      size  = 20
    }
  }

  network_interface {
    network = "default"
    access_config {} # ephemeral public IP
  }

  metadata_startup_script = file("${path.module}/../scripts/setup.sh")
}
