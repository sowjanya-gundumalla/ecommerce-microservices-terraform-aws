#!/bin/bash
apt-get update -y
apt-get install -y docker.io
systemctl start docker
systemctl enable docker

docker pull sowjanyagundumalla/ecommerce-user:latest
docker pull sowjanyagundumalla/ecommerce-products:latest
docker pull sowjanyagundumalla/ecommerce-orders:latest
docker pull sowjanyagundumalla/ecommerce-cart:latest
docker pull sowjanyagundumalla/ecommerce-frontend:latest

docker run -d -p 3001:3001 --name user-service sowjanyagundumalla/ecommerce-user:latest
docker run -d -p 3002:3002 --name products-service sowjanyagundumalla/ecommerce-products:latest
docker run -d -p 3003:3003 --name orders-service sowjanyagundumalla/ecommerce-orders:latest
docker run -d -p 3004:3004 --name cart-service sowjanyagundumalla/ecommerce-cart:latest
docker run -d -p 3000:3000 --name frontend-service sowjanyagundumalla/ecommerce-frontend:latest
