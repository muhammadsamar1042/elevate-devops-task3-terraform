# Task 3: Infrastructure as Code (IaC) with Terraform

This repository provisions a local Docker container using **Terraform** and the **Docker provider** on a **CentOS Stream 9** virtual machine (`192.168.223.129`).

## Deliverables
- `main.tf` — Terraform configuration defining the `kreuzwerker/docker` provider, `nginx:alpine` image, and `terraform-nginx-demo` container (port `8085:80`).
- `execution_logs.txt` — Recorded output of `terraform init`, `terraform plan`, `terraform apply`, `terraform state`, and `terraform destroy`.
- `README.md` — Task overview and execution guide.

## Commands Executed
terraform init
terraform plan
terraform apply -auto-approve
terraform state list
terraform state show docker_container.web_container
terraform destroy -auto-approve
