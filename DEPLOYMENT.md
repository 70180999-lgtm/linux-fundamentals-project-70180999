# Deployment Guide

## 1. Server Setup
Launch an Ubuntu EC2 instance on AWS.

## 2. Install Docker
sudo apt update
sudo apt install docker.io -y
sudo systemctl enable --now docker

## 3. Build Docker Image
cd ~/linux-fundamentals-project
docker build -t mysite:1.0 .

## 4. Run Container
docker run -d --name mysite-container --restart unless-stopped -p 80:80 mysite:1.0

## 5. Verify Website
curl -I http://localhost
curl http://localhost/health.txt

## 6. Deploy Using Script
./scripts/deploy.sh

## 7. Backup Website
./scripts/backup.sh
