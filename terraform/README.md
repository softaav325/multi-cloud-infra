# Infrastructure as Code (IaC) - Multi-Cloud Deployment (Yandex, AWS, Azure)

This repository contains Terraform configurations for managing cloud infrastructure across multiple providers. The project demonstrates infrastructure patterns for Yandex Cloud, AWS, and Azure, including network setup, compute instances, and scalable Kubernetes clusters.

## 📂 Project Structure

```text
AWS/
├── dev/                # Development environment configuration
│   ├── main.tf         # Root module for Dev
│   ├── variables.tf    # Dev environment variables
│   ├── provider.tf      # AWS Provider config
│   └── start.sh        # User-data initialization script
├── prod/                # Production environment configuration
│   ├── main.tf         # Root module for Prod
│   ├── variables.tf    # Prod environment variables
│   ├── provider.tf      # AWS Provider config
│   └── start.sh        # User-data initialization script
└── modules/            # Reusable infrastructure modules
    ├── vpc/            # Virtual Private Cloud (Network)
    ├── instance/       # EC2 Compute Instances
    ├── secgroup/       # Security Groups (Firewall)
    ├── dnsrec/         # Route53 DNS Records
    └── eks/            # Amazon EKS (Managed Kubernetes) with CPU/GPU scaling

AZURE/
├── prod/                # Production environment configuration
│   ├── main.tf         # Root module for Prod
│   └── variables.tf    # Prod environment variables
├── provider.tf          # Azure Provider config
└── modules/            # Reusable infrastructure modules
    ├── vpc/            # Virtual Network
    ├── instance/       # Azure Virtual Machines
    └── aks/            # Azure Kubernetes Service (AKS) with CPU/GPU scaling

Yandex/
├── dev/                # Development environment configuration
├── prod/                # Production environment configuration
└── modules/            # Reusable infrastructure modules
    ├── vpc/            # Yandex VPC
    ├── instance/       # Compute Instances
    └── k8s/            # Yandex Managed Kubernetes
```

## 🚀 Features

### 🌐 Networking & DNS
- **VPC Module**: Automated creation of a Virtual Private Cloud and public subnets.
- **DNS Module**: Integration with AWS Route53 to manage zone records and map them to instance IPs.
- **Security Groups**: Dynamic port configuration for controlling ingress and egress traffic.

### 💻 Compute
- **EC2 Instances**: Scalable deployment of virtual machines with custom `user-data` scripts for automatic configuration.
- **EKS Cluster**: A fully managed Kubernetes cluster featuring:
  - **CPU Node Group**: Scalable worker nodes for general purpose workloads.
  - **GPU Node Group**: Specialized nodes (e.g., `p3.2xlarge`) for ML/AI workloads with independent scaling.

## 🛠 Prerequisites

- [Terraform](https://www.terraform.io/downloads) (v1.0+)
- AWS Account and configured CLI credentials (`aws configure`)
- Existing Route53 Hosted Zone (if using the `dnsrec` module)

## ⚙️ Deployment

1. **Initialize Terraform**:
   ```bash
   cd AWS/dev
   terraform init
   ```

2. **Apply Configuration**:
   ```bash
   terraform apply -var="my_dns=example.com" -var="ami_id=ami-xxxxxx" -var="key_name=my-key"
   ```

## 📝 Migration Notes
The infrastructure was ported from Yandex Cloud to AWS. Key changes include:
- `yandex_vpc_network` $\rightarrow$ `aws_vpc`
- `yandex_compute_instance` $\rightarrow$ `aws_instance`
- `yandex_dns_recordset` $\rightarrow$ `aws_route53_record`
- Yandex Managed Kubernetes $\rightarrow$ Amazon EKS
