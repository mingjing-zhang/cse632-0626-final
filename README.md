# CSE632 Final Project — NGINX on Kubernetes (GCP)

NGINX Student Portal deployed in a Docker container managed by Kubernetes (k3s) on a GCP Compute Engine instance, provisioned with Terraform.

## Architecture

```
Internet → GCP Firewall (80, 30080) → GCE VM (Ubuntu 22.04)
  └─ k3s (Kubernetes)
       └─ Pod: nginx-portal (Docker image: cse632-nginx)
            └─ Service: NodePort 30080 → Container port 80
```

## Quick Start

### Prerequisites
- [Terraform](https://developer.hashicorp.com/terraform/install) installed
- [gcloud CLI](https://cloud.google.com/sdk/docs/install) installed and authenticated
- A GCP project with Compute Engine API enabled

### Deploy

```bash
# 1. Configure your project ID
cd terraform
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars with your GCP project ID

# 2. Deploy
terraform init
terraform plan
terraform apply

# 3. Access the website
# Terraform will output the public IP — open it in your browser
# Note: startup script takes ~3-5 minutes to complete
```

### Verify

```bash
# SSH into the VM
gcloud compute ssh cse632-nginx-server --zone=us-central1-a

# Check k3s and pods
sudo kubectl get nodes
sudo kubectl get pods
sudo kubectl get svc
```

### Tear Down

```bash
cd terraform
terraform destroy
```

## File Structure

```
cse632-0626-final/
├── Dockerfile              # NGINX image with index.html
├── index.html              # Student portal page
├── k8s/
│   └── deployment.yaml     # Kubernetes Deployment + Service
├── terraform/
│   ├── main.tf             # GCE instance + firewall rules
│   ├── variables.tf        # Input variables
│   ├── outputs.tf          # Public IP output
│   └── terraform.tfvars.example
├── scripts/
│   └── setup.sh            # VM startup: Docker + k3s + deploy
└── README.md
```
