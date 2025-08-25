# 详细分析

import pandas as pd
prices = pd.Series([100, 102, 101, 103, 105, 104, 106, 108, 107, 109,
                    111, 110, 112, 114, 113, 115, 117, 116, 118, 120])

delta = prices.diff()
print("价格变化:")
print(delta.dropna())

gain = delta.where(delta > 0, 0)
loss = -delta.where(delta < 0, 0)

print("\n上涨幅度:")
print(gain.dropna())
print("\n下跌幅度:")
print(loss.dropna())

# 计算第14个位置的RSI
avg_gain_14 = gain[1:15].mean()  # 前14个变化的平均上涨
avg_loss_14 = loss[1:15].mean()  # 前14个变化的平均下跌

print(f"\n第14天的平均上涨: {avg_gain_14:.6f}")
print(f"第14天的平均下跌: {avg_loss_14:.6f}")
print(f"RS = {avg_gain_14/avg_loss_14:.6f}")
print(f"RSI = {100 - (100 / (1 + avg_gain_14/avg_loss_14)):.6f}")
