import requests

url = "https://api.metals.live/v1/spot/gold"
response = requests.get(url)
if response.status_code == 200:
    gold_price = response.json()[0]['price']
    print(f"当前黄金现货价格: ${gold_price}/盎司")
else:
    print("获取失败")
