from midiutil import MIDIFile
from midi2audio import FluidSynth
import time
import os


def midi_to_note_name(midi_num):
	"""将MIDI音符编号转换为音名"""
	notes = ['C', 'C#', 'D', 'D#', 'E', 'F', 'F#', 'G', 'G#', 'A', 'A#', 'B']
	octave = midi_num // 12 - 1
	note_index = midi_num % 12
	return f"{notes[note_index]}{octave}"


def generate_chord(root_note=60, chord_type='major'):
	"""生成三和弦"""
	chords = {
		'major': [0, 4, 7],
		'minor': [0, 3, 7],
		'dim': [0, 3, 6]
	}
	chord_notes = [root_note + interval for interval in chords[chord_type]]
	return chord_notes, [midi_to_note_name(n) for n in chord_notes]


# 测试配置
soundfont_path = "/Users/syk/PycharmProjects/pythonProject2/GeneralUser-GS/GeneralUser-GS.sf2"
bpm = 60  # 慢速方便听辨


def test_chord(root_note, chord_type):
	"""测试单个和弦"""
	# 生成和弦信息
	chord_notes, note_names = generate_chord(root_note, chord_type)
	chord_name = f"{midi_to_note_name(root_note)}_{chord_type}"

	# 创建MIDI文件
	midi = MIDIFile(1)
	midi.addTempo(0, 0, bpm)
	midi.addProgramChange(0, 0, 0, 0)  # 钢琴音色

	# 分步播放每个音符（每个音0.5拍）
	for i, note in enumerate(chord_notes):
		midi.addNote(0, 0, note, time=i * 0.5, duration=0.5, volume=80)

	# 完整和弦播放（从第2拍开始，持续2拍）
	for note in chord_notes:
		midi.addNote(0, 0, note, time=2, duration=2, volume=100)

	# 保存临时文件
	temp_file = f"test_{chord_name}.mid"
	with open(temp_file, "wb") as f:
		midi.writeFile(f)

	# 播放测试
	print(f"【{chord_name}】")
	print(f"组成音：{' - '.join(note_names)} ({', '.join(map(str, chord_notes))})")
	print("播放顺序：逐个音符 → 完整和弦")
	FluidSynth(soundfont_path).play_midi(temp_file)
	time.sleep(4)  # 等待播放完成
	os.remove(temp_file)
	print("-" * 50)


# 主程序
if __name__ == "__main__":
	# 生成所有自然音级大三和弦（C4到B4）
	major_roots = {
		'C': 60,  # C4
		'D': 62,  # D4
		'E': 64,  # E4
		'F': 65,  # F4
		'G': 67,  # G4
		'A': 69,  # A4
		'B': 71  # B4
	}

	# 测试所有大三和弦
	for note_name, midi_root in major_roots.items():
		test_chord(midi_root, 'major')

# 可选：添加八度扩展测试
# test_chord(48, 'major')  # C3大调和弦
# test_chord(72, 'major')  # C5大调和弦
