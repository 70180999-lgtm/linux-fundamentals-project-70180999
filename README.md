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
## Scheduled Automation

The project uses Cron jobs for automatic maintenance:

- Health Check: Runs every 5 minutes.
- Backup: Runs daily at 2:00 AM.

## Deployment Verification

The following commands were used to verify deployment:

- `docker ps` - Checks the running container.
- `curl -I http://localhost` - Checks the website response.
- `curl http://localhost/health.txt` - Checks website health.

## Backup Management

Website backups are stored in the `~/backups` directory.
The backup script retains only the latest three backup files.
## Security Audit and Hardening Results

The EC2 Ubuntu server was configured with the following security measures:

- UFW firewall enabled with default deny incoming policy.
- SSH root login disabled.
- SSH password authentication disabled.
- SSH public key authentication enabled.
- Unattended security updates enabled.
- Project scripts secured with 750 permissions.
- Lynis security audit performed.
- Chkrootkit malware scanner installed.

### Lynis Audit Result

Final recorded hardening index: 66

Firewall and malware scanner detection were confirmed during the audit.
