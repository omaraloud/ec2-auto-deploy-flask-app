#!/bin/bash

# Quick test script for EC2 deployment
# Run this on your EC2 instance to test the app

echo "Testing Flask app deployment..."

# Check if the service is running
sudo systemctl status flask-app

# Test the endpoints
echo "Testing endpoints..."
curl -f http://localhost:5000/ || echo "Main endpoint failed"
curl -f http://localhost:5000/version || echo "Version endpoint failed"
curl -f http://localhost:5000/health || echo "Health endpoint failed"

# Check logs
echo "Recent logs:"
sudo journalctl -u flask-app --no-pager -n 10

echo "Test complete!"
