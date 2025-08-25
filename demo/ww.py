import asyncio
import edge_tts

async def text_to_speech():
    text = "您的文本内容..."
    voice = "zh-CN-YunxiaNeural"  # 推荐使用晓晓(zh-CN-XiaoxiaoNeural)
    communicate = edge_tts.Communicate(text, voice)
    await communicate.save("output.mp3")

asyncio.run(text_to_speech())  # 关键：通过事件循环执行
