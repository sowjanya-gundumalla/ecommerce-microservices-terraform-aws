# E-Commerce Microservices - Terraform & Docker on AWS

## Overview
Deployment of a multi-service Node.js e-commerce application using Terraform and Docker on AWS EC2.

## Services
| Service  | Port |
|----------|------|
| Frontend | 3000 |
| User     | 3001 |
| Products | 3002 |
| Orders   | 3003 |
| Cart     | 3004 |

## DockerHub Images
- sowjanyagundumalla/ecommerce-frontend
- sowjanyagundumalla/ecommerce-user
- sowjanyagundumalla/ecommerce-products
- sowjanyagundumalla/ecommerce-orders
- sowjanyagundumalla/ecommerce-cart

## Infrastructure (Terraform)
- VPC with public subnet in ap-south-1
- Internet Gateway and Route Table
- Security Group allowing ports 22, 3000-3004
- EC2 t3.small instance (Ubuntu 22.04)
- User-data script installs Docker and runs all 5 containers

## Deployment Steps
1. Build and push Docker images to DockerHub
2. cd terraform/
3. terraform init
4. terraform plan
5. terraform apply -auto-approve

## Output
- Public IP: 52.66.135.159
- Frontend URL: http://52.66.135.159:3000
