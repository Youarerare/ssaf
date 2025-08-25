from midiutil import MIDIFile
import fluidsynth
import os
import time

from midi2audio import FluidSynth

# 手动指定库路径
os.environ['FLUIDSYNTH_LIB'] = '/opt/homebrew/lib/libfluidsynth.dylib'

# 1. 创建MIDI文件
midi = MIDIFile(1)
midi.addTempo(0, 0, 120)

track = 0
time_pos = 0
melody = [
    ('E4', 1), ('E4', 1), ('F4', 1), ('G4', 1),
    ('G4', 1), ('F4', 1), ('E4', 1), ('D4', 1)
]

for note, duration in melody:
    midi.addNote(track, 0,
                pitch={'C4':60, 'D4':62, 'E4':64, 'F4':65, 'G4':67}[note],
                time=time_pos, duration=duration, volume=100)
    time_pos += duration

# 2. 临时保存MIDI文件
temp_midi = "temp.mid"
with open(temp_midi, "wb") as f:
    midi.writeFile(f)

# 3. 初始化FluidSynth
fs = fluidsynth.Synth()
fs.start()  # 必须先启动合成器

# 加载SoundFont
sfid = fs.sfload("/Users/syk/PycharmProjects/pythonProject2/GeneralUser-GS/GeneralUser-GS.sf2")
fs.program_select(0, sfid, 0, 0)  # 使用钢琴音色

# 4. 创建 MIDI 播放器对象 [citation:5][citation:11]
fs = FluidSynth("/Users/syk/PycharmProjects/pythonProject2/GeneralUser-GS/GeneralUser-GS.sf2")
fs.play_midi(temp_midi)
# 等待播放完成

os.remove(temp_midi)
