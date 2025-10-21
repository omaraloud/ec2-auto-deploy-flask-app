from flask import Flask, jsonify
import os
# TODO: Add proper logging later
# import logging

app = Flask(__name__)

# Basic route - had to change from port 5000 because macOS AirPlay was using it
@app.route('/')
def hello():
    return "Hello from EC2 v1"

@app.route('/version')
def version():
    # Simple version endpoint for checking deployments
    return jsonify({"version": "1.0"})

@app.route('/health')
def health():
    # Health check for monitoring (learned this from AWS docs)
    return jsonify({"status": "healthy", "service": "flask-app"})

# Had issues with port 5000 on macOS, using 8000 for local dev
if __name__ == '__main__':
    app.run(host='0.0.0.0', port=8000, debug=True)
else:
    # This is for Gunicorn in production
    application = app
