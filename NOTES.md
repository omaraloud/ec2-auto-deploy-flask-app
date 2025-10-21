# Project Notes

## Issues I ran into:

1. **Port 5000 conflict on macOS** - AirPlay uses this port, had to switch to 8000 for local dev
2. **SSH key permissions** - Had to chmod 400 the .pem file
3. **Systemd service not starting** - Forgot to enable it first
4. **GitHub Actions failing** - SSH key format was wrong in secrets

## Things I learned:

- How to use systemd for process management
- GitHub Actions for CI/CD
- EC2 security groups and networking
- Nginx as reverse proxy (optional)
- Virtual environments in production

## TODO:

- [ ] Add proper logging
- [ ] Add database support
- [ ] Add HTTPS/SSL
- [ ] Add monitoring/alerting
- [ ] Add tests

## Useful commands:

```bash
# Check service status
sudo systemctl status flask-app

# View logs
sudo journalctl -u flask-app -f

# Test endpoints
curl http://localhost:5000
curl http://localhost:5000/health

# Restart service
sudo systemctl restart flask-app
```

## Resources used:

- Flask documentation
- AWS EC2 user guide
- GitHub Actions docs
- Systemd documentation
