#!/bin/bash

# EC2 Setup Script
# Run this on your EC2 instance after SSH connection

echo "Setting up EC2 for Flask app..."

# Update packages
sudo apt update && sudo apt upgrade -y

# Install Python and other stuff
sudo apt install python3 python3-pip python3-venv git nginx -y

# Create app directory
mkdir -p /home/ubuntu/flask-app
cd /home/ubuntu/flask-app

# Clone your repo (replace with your actual repo URL)
echo "Don't forget to replace the repo URL below:"
echo "git clone https://github.com/YOUR_USERNAME/YOUR_REPO.git ."

# Setup Python environment
python3 -m venv venv
source venv/bin/activate

# Install requirements
pip install -r requirements.txt

# Setup systemd service
sudo cp flask-app.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable flask-app

# Optional: Setup nginx (comment out if you don't want it)
# sudo cp nginx.conf /etc/nginx/sites-available/flask-app
# sudo ln -s /etc/nginx/sites-available/flask-app /etc/nginx/sites-enabled/
# sudo rm /etc/nginx/sites-enabled/default
# sudo nginx -t
# sudo systemctl restart nginx

# Start the app
sudo systemctl start flask-app

echo "Done! Check if it's working:"
echo "sudo systemctl status flask-app"
echo "curl http://localhost:5000"
