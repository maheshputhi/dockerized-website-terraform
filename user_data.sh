
#!/bin/bash

set -euxo pipefail

# Update packages
dnf update -y

# Install Git and Docker
dnf install -y git docker

# Start Docker service
systemctl enable docker
systemctl start docker

# Download project from GitHub
cd /opt

git clone "${github_repo}" website-project

# Enter project directory
cd website-project

# Build custom Docker image
docker build -t mahesh-website:1.0 .

# Run Docker container
docker run -d \
  --name mahesh-website \
  --restart unless-stopped \
  -p 80:80 \
  mahesh-website:1.0
