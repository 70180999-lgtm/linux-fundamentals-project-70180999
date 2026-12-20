# Linux Fundamentals Project

## Deploy and Harden Your Portfolio Website on AWS

### Project Overview
This project demonstrates the deployment of a personal portfolio website on an AWS EC2 Ubuntu server using Docker and Nginx.

## Technologies Used
- AWS EC2
- Ubuntu Linux
- Docker
- Nginx
- Bash Scripting
- Git and GitHub
- HTML and CSS

## Website Pages
1. Home
2. About
3. Projects
4. Contact

## Automation Scripts
- deploy.sh: Builds and deploys the Docker container.
- healthcheck.sh: Checks website availability and logs results.
- backup.sh: Creates timestamped backups and keeps the latest three.

## Security and Hardening
- System updates and unattended upgrades
- SSH key-based authentication
- Root SSH login disabled
- UFW firewall configuration
- Least-privilege file permissions
- Lynis security audit
- Malware scanner installation

## Website Health Check
The website includes a health.txt file that returns OK.

## Deployment
The website is hosted using an Nginx Docker container on AWS EC2.

## Author
Syeda Talia Abbas

BS Robotics and Artificial Intelligence  
The University of Lahore
