# EC2 Auto-Deploy Flask App

A Flask web app that auto-deploys to AWS EC2 using GitHub Actions. Built this for my computer engineering class to learn about cloud deployment and CI/CD.

## What this does

- Simple Flask app with a few endpoints
- Auto-deploys to EC2 when you push to GitHub
- Uses GitHub Actions for CI/CD
- Shows how to set up EC2 from scratch

Endpoints:
- `/` - Main page
- `/version` - Version info
- `/health` - Health check

## Setup

### Local Development
```bash
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
python app/main.py
```

### EC2 Setup (Quick Version)

1. **Launch EC2 Instance**
   - Use Ubuntu 22.04 LTS
   - t2.micro (free tier)
   - Security groups: SSH (22), HTTP (80), Custom (5000)

2. **Connect and Setup**
   ```bash
   ssh -i your-key.pem ubuntu@YOUR_EC2_IP
   sudo apt update
   sudo apt install python3 python3-pip python3-venv git nginx -y
   ```

3. **Deploy App**
   ```bash
   mkdir -p /home/ubuntu/flask-app
   cd /home/ubuntu/flask-app
   git clone YOUR_REPO_URL .
   python3 -m venv venv
   source venv/bin/activate
   pip install -r requirements.txt
   ```

4. **Setup as Service**
   ```bash
   sudo cp flask-app.service /etc/systemd/system/
   sudo systemctl daemon-reload
   sudo systemctl enable flask-app
   sudo systemctl start flask-app
   ```

### GitHub Actions

Add these secrets in your GitHub repo:
- `EC2_HOST` - Your EC2 public IP
- `EC2_USER` - `ubuntu`
- `EC2_KEY` - Contents of your .pem key file

## Notes

- Had to use port 8000 locally because macOS AirPlay uses 5000
- The systemd service runs on port 5000 for production
- Nginx config is included but optional
- Make sure your EC2 security groups allow the right ports

## Troubleshooting

- If deployment fails, check the GitHub Actions logs
- SSH into EC2 and run `sudo systemctl status flask-app`
- Check logs with `sudo journalctl -u flask-app -f`

## Files

- `app/main.py` - Flask application
- `requirements.txt` - Python dependencies
- `flask-app.service` - Systemd service config
- `.github/workflows/deploy.yml` - GitHub Actions workflow
- `nginx.conf` - Nginx config (optional)