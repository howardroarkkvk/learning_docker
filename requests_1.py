import requests

url="http://127.0.0.1:8000/predict"

params={
  "features": [
    0.5,0.6,0.7,0.8
  ]
}
response=requests.post(url,json=params)

print(response.status_code)
print(response.json())


