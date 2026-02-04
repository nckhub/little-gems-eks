# Little Gems – AWS EKS Platform

A production-ready, modular AWS EKS platform built using Terraform, following DevOps best practices for scalability, security, and multi-environment deployments.

---

## 🏗 Architecture Overview

- **Cloud Provider**: AWS (us-east-1)
- **Infrastructure as Code**: Terraform
- **Container Orchestration**: Amazon EKS
- **Networking**: Custom VPC with public & private subnets
- **IAM**:
  - EKS Cluster & Node IAM roles
  - IRSA (OIDC) enabled
  - AWS Load Balancer Controller IAM integration
- **State Management**: Remote backend (S3 + DynamoDB)

---

## 📁 Repository Structure

```text
little-gems-eks/
├── terraform/
│   ├── environments/
│   │   └── dev/
│   │       ├── backend.tf
│   │       ├── main.tf
│   │       └── terraform.tfvars
│   └── modules/
│       ├── network/
│       ├── eks/
│       ├── iam/
│       └── alb-controller/
│
├── kubernetes/
│   ├── alb-controller/
│   ├── ingress/
│   ├── frontend/
│   └── backend/
│
├── app/
│   ├── frontend-react/
│   └── backend-springboot/
│
└── README.md
