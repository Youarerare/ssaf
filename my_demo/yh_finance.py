import yfinance as yf
import pandas as pd
import matplotlib.pyplot as plt
from datetime import datetime, timedelta

# 获取过去一年的黄金ETF数据
end_date = datetime.now()
start_date = end_date - timedelta(days=10)

# 下载数据
gold_data = yf.download('GLD', start=start_date, end=end_date)

# def analyze_gold_price():
# 	"""
# 	完整的黄金价格分析示例
# 	"""
# 	# 获取过去一年的黄金ETF数据
# 	end_date = datetime.now()
# 	start_date = end_date - timedelta(days=180)
#
# 	# 下载数据
# 	gold_data = yf.download('GLD', start=start_date, end=end_date)
#
# 	# 计算技术指标
# 	gold_data['MA20'] = gold_data['Close'].rolling(window=20).mean()
# 	gold_data['MA50'] = gold_data['Close'].rolling(window=50).mean()
#
# 	# 计算RSI
# 	def calculate_rsi(prices, period=14):
# 		delta = prices.diff()
# 		gain = delta.where(delta > 0, 0)
# 		loss = -delta.where(delta < 0, 0)
# 		avg_gain = gain.rolling(window=period).mean()
# 		avg_loss = loss.rolling(window=period).mean()
# 		rs = avg_gain / avg_loss
# 		rsi = 100 - (100 / (1 + rs))
# 		return rsi
#
# 	gold_data['RSI'] = calculate_rsi(gold_data['Close'])
#
# 	# 显示最新数据
# 	print("最新黄金价格数据:")
# 	print(gold_data[['Close', 'MA20', 'MA50', 'RSI']].tail())
#
# 	# 绘制图表
# 	fig, (ax1, ax2) = plt.subplots(2, 1, figsize=(12, 8))
#
# 	# 价格图
# 	ax1.plot(gold_data.index, gold_data['Close'], label='Gold Price', linewidth=2)
# 	ax1.plot(gold_data.index, gold_data['MA20'], label='MA20', alpha=0.7)
# 	ax1.plot(gold_data.index, gold_data['MA50'], label='MA50', alpha=0.7)
# 	ax1.set_title('Gold Price with Moving Averages')
# 	ax1.legend()
# 	ax1.grid(True, alpha=0.3)
#
# 	# RSI图
# 	ax2.plot(gold_data.index, gold_data['RSI'], label='RSI', color='orange')
# 	ax2.axhline(y=70, color='r', linestyle='--', alpha=0.7, label='Overbought')
# 	ax2.axhline(y=30, color='g', linestyle='--', alpha=0.7, label='Oversold')
# 	ax2.set_title('RSI Indicator')
# 	ax2.set_ylim(0, 100)
# 	ax2.legend()
# 	ax2.grid(True, alpha=0.3)
#
# 	plt.tight_layout()
# 	plt.show()
#
# 	return gold_data
#
# # 运行分析
# gold_analysis = analyze_gold_price()
