import asyncio
import edge_tts
from pygame import mixer  # 需要安装：pip install pygame


async def preview_voice(voice_name: str, text: str):
	"""实时播放指定音色的语音"""
	print(f"\n▶ 正在试听：{voice_name}")
	communicate = edge_tts.Communicate(
		text=text,
		voice=voice_name,
		rate="+0%",  # 默认加速10%更清晰
		volume="+10%"
	)

	# 生成临时音频并播放
	await communicate.save("temp_preview.mp3")
	mixer.init()
	mixer.music.load("temp_preview.mp3")
	mixer.music.play()

	# 等待播放完成（异步兼容）
	while mixer.music.get_busy():
		await asyncio.sleep(0.1)


async def main():
	test_text = "在现代社会，随着科技的飞速发展和生活方式的深刻变化，我们的脊柱正面临着前所未有的挑战。长时间坐在办公桌前、低头看手机、缺乏运动等生活习惯，不仅增加了脊柱的负担，还加速了脊柱的退化。想象一下，一位中年男性，长期从事办公室工作，每天长时间坐在电脑前，下班后又习惯性地低头玩手机。久而久之，他开始感到颈椎和腰椎的疼痛，严重影响了生活质量。他尝试过各种治疗方法，但效果总是不尽如人意。"

	# 精选测试音色列表[citation:11][citation:17]
	voices = [
		"zh-CN-XiaoxiaoNeural",  # 晓晓（少女音）
		# "zh-CN-YunxiNeural",  # 云溪（青年男声）
		# "zh-CN-YunyangNeural",  # 云扬（新闻腔）
		# "zh-CN-XiaoyiNeural",  # 小艺（活泼女声）
		# "zh-CN-YunjianNeural",  # 云健（沉稳男声）
		# "zh-TW-HsiaoChenNeural",  # 台湾女声
		# "zh-HK-HiuMaanNeural",  # 香港女声,
		# "zh-CN-liaoning-XiaobeiNeural",  # 东北方言
		# "ja-JP-NanamiNeural"  # 日语女声
	]

	for voice in voices:
		await preview_voice(voice, test_text)
		# 按回车试听下一个音色
		input("按 Enter 继续测试下一个音色...")


if __name__ == "__main__":
	asyncio.run(main())
