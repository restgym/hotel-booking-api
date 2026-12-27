import requests
import json

class Authenticate:

    token = None

    def get_token(self):
        signin_url = "http://localhost:8080/api/auth/signin"
        signin_payload = json.dumps({
            "username": "admin",
            "password": "password"
        })
        headers = {
            'Content-Type': 'application/json',
            'Accept': 'application/json'
        }
        signin_response = requests.request("POST", signin_url, headers=headers, data=signin_payload)
        self.token = str(signin_response.json()['token'])
        print(f"Token retrieved: {self.token}")

    def request(self, flow):
        if self.token == None:
            self.get_token()
        flow.request.headers["Authorization"] = "Bearer " + self.token

addons = [Authenticate()]
