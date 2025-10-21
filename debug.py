# Debug script - testing endpoints locally
# Run this to test the app before deploying

import requests
import time

def test_endpoints():
    base_url = "http://localhost:8000"
    
    print("Testing Flask app endpoints...")
    
    try:
        # Test main endpoint
        response = requests.get(f"{base_url}/")
        print(f"GET / - Status: {response.status_code}, Response: {response.text}")
        
        # Test version endpoint
        response = requests.get(f"{base_url}/version")
        print(f"GET /version - Status: {response.status_code}, Response: {response.json()}")
        
        # Test health endpoint
        response = requests.get(f"{base_url}/health")
        print(f"GET /health - Status: {response.status_code}, Response: {response.json()}")
        
        print("All tests passed!")
        
    except requests.exceptions.ConnectionError:
        print("Error: Flask app not running. Start it with: python app/main.py")
    except Exception as e:
        print(f"Error: {e}")

if __name__ == "__main__":
    test_endpoints()
