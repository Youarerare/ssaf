from midiutil import MIDIFile
from midi2audio import FluidSynth

import os
import random

sf_path = "/Users/syk/PycharmProjects/pythonProject2/GeneralUser-GS/GeneralUser-GS.sf2"
def generate_scale(root_note=60, mode='major'):
    """生成音阶音符"""
    scales = {
        'major': [0, 2, 4, 5, 7, 9, 11],
        'minor': [0, 2, 3, 5, 7, 8, 10],
        'harmonic_minor': [0, 2, 3, 5, 7, 8, 11]
    }
    return [root_note + interval for interval in scales[mode]]

# 使用示例：生成C大调音阶
c_major_scale = generate_scale(60, 'major')  # [60(C4), 62(D4), 64(E4)...]

def generate_chord(root_note=60, chord_type='major'):
    """生成三和弦"""
    chords = {
        'major': [0, 4, 7],
        'minor': [0, 3, 7],
        'dim': [0, 3, 6]
    }
    return [root_note + interval for interval in chords[chord_type]]

# 使用示例：生成C大三和弦 [C4, E4, G4]
c_major_chord = generate_chord(60, 'major')


rhythm_patterns = {
    'basic': [1, 1, 1, 1],
    'syncopated': [0.5, 0.5, 1, 0.5, 0.5],
    'triplet': [0.33, 0.33, 0.34]
}

# 随机选择节奏型
import random
current_rhythm = random.choice(list(rhythm_patterns.values()))

def generate_melody(scale, length=8, jump_prob=0.2):
    """生成随机旋律"""
    melody = []
    current_note = random.choice(scale)
    for _ in range(length):
        if random.random() < jump_prob:  # 20%概率跳进
            current_note = random.choice(scale)
        else:  # 80%概率级进
            current_note += random.choice([-1, 1])
            current_note = max(min(current_note, max(scale)), min(scale))
        melody.append(current_note)
    return melody

# 使用示例
melody_notes = generate_melody(c_major_scale, length=16)


# 初始化
midi = MIDIFile(2)
bpm = 120
midi.addTempo(0, 0, bpm)
midi.addProgramChange(0, 0, 0, 0)  # 主音轨钢琴
midi.addProgramChange(1, 0, 0, 48)  # 伴奏音轨弦乐

# 生成音乐素材
scale = generate_scale(60, 'harmonic_minor')
melody = generate_melody(scale, length=16)
chords = [generate_chord(note, 'minor') for note in scale[::2]]

# 添加主旋律
time_pos = 0
for note in melody:
    midi.addNote(0, 0, note, time_pos, duration=0.5, volume=100)
    time_pos += 0.5

# 添加和弦伴奏
chord_time = 0
for chord in chords:
    for note in chord:
        midi.addNote(1, 0, note, chord_time, duration=2, volume=80)
    chord_time += 2

# 保存并播放
temp_midi = "advanced.mid"
with open(temp_midi, "wb") as f:
    midi.writeFile(f)

fs = FluidSynth(sf_path)
fs.play_midi(temp_midi)
os.remove(temp_midi)
