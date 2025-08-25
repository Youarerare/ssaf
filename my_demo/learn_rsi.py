import pandas as pd
import numpy as np


def calculate_rsi(prices, period=14):
	"""
	计算RSI指标
	prices: 价格序列
	period: 计算周期，默认14天
	"""
	delta = prices.diff()
	gain = delta.where(delta > 0, 0)
	loss = -delta.where(delta < 0, 0)

	avg_gain = gain.rolling(window=period).mean()
	avg_loss = loss.rolling(window=period).mean()

	rs = avg_gain / avg_loss
	rsi = 100 - (100 / (1 + rs))

	return rsi


# 示例数据
prices = pd.Series([100, 102, 101, 103, 105, 104, 106, 108, 107, 109,
					111, 110, 112, 114, 113, 115, 117, 116, 118, 120])

rsi = calculate_rsi(prices)
print("RSI值:")
print(rsi.dropna())
