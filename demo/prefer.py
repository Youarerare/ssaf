from midiutil import MIDIFile
from midi2audio import FluidSynth
import time
import os

# 配置参数
soundfont_path = "/Users/syk/PycharmProjects/pythonProject2/GeneralUser-GS/GeneralUser-GS.sf2"
bpm = 100
track = 0
channel = 0
volume = 100


def create_melody():
    midi = MIDIFile(2)
    midi.addTempo(track, 0, bpm)

    # 主旋律音轨（通道0）
    midi.addProgramChange(0, 0, 0, 4)  # 电钢琴
    # 伴奏音轨（通道1）
    midi.addProgramChange(1, 1, 0, 25)  # 钢弦吉他

    # =======================
    # 精确主旋律（修复时间计算）
    # =======================
    melody_notes = [
        # 时间单位：拍（4/4拍）
        (74, 0.75, 0),   # 把
        (74, 0.25, 0.75),# 昨～
        (74, 2, 1),      # 天～
        (72, 1, 3),      # 都
        (71, 1, 4),      # 作
        (69, 1.5, 5),    # 废
        (67, 0.5, 6.5),  # 想
        (66, 0.5, 7),    # 要
        (64, 2.5, 7.5),  # ～
        (62, 1.5, 10),   # 让
        (64, 0.5, 11.5), # 我
        (66, 1, 12),     # ～
        (67, 2, 13),     # 不
        (66, 1, 15),     # ～
        (64, 1.5, 16),   # 后
        (62, 0.5, 17.5), # 悔
        (61, 2, 18),     # ～
        (59, 3, 20)      # 尾音
    ]

    # 添加主旋律（参数顺序：轨道，通道，音高，开始时间，持续时间，音量）
    for track_num, (note, duration, start) in enumerate([(m[0], m[1], m[2]) for m in melody_notes]):
        midi.addNote(0, 0, note+12, start, duration*0.95, volume)

    # =======================
    # 修正后的吉他伴奏（修复时间冲突）
    # =======================
    chords = [
        (50, 0, 4),   # D
        (47, 4, 4),   # Bm
        (45, 8, 4),   # A
        (43, 12, 4),  # G
        (50, 16, 4)  # D
    ]

    # 吉他分解模式（每个和弦独立时间计算）
    arpeggio_pattern = [
        (0.0, 0.5),
        (0.5, 0.5),
        (1.0, 1.0),
        (2.0, 0.5),
        (2.5, 0.5),
        (3.0, 1.0)
    ]

    for root, start_time, duration in chords:
        intervals = [root, root+4, root+7, root+12, root+7, root+4]
        for idx, (note_offset, (time_offset, note_dur)) in enumerate(zip(intervals, arpeggio_pattern)):
            absolute_time = start_time + time_offset
            midi.addNote(1, 1, note_offset, absolute_time, note_dur, 70)

    # 保存文件
    with open("preference.mid", "wb") as f:
        midi.writeFile(f)

def play_melody():
    FluidSynth(soundfont_path).play_midi("preference.mid")
    time.sleep(22)
    os.remove("preference.mid")

if __name__ == "__main__":
    create_melody()
    print("正在演奏《偏爱》前20秒精确还原版...")
    play_melody()
    print("演奏结束！")