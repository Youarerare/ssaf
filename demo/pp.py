import pygame
import numpy as np

pygame.init()
pygame.mixer.init(44100, -16, 2, 2048)

screen = pygame.display.set_mode((1000, 400))
pygame.display.set_caption("键盘钢琴 - QWERTY/ASDFGH 模式")

WHITE = (255, 255, 255)
BLACK = (0, 0, 0)
BLUE = (0, 0, 255)
RED = (255, 0, 0)

NOTE_NAMES = ['C', 'D', 'E', 'F', 'G', 'A', 'B']

# 新键位顺序
KEYS = list("asdfghjkl;") + list("qwertyuiop")
# 20个键
NOTES_LIST = [
    # asdfghjkl; 行
    ('a', 'C', 3), ('s', 'D', 3), ('d', 'E', 3), ('f', 'F', 3), ('g', 'B', 3),
    ('h', 'C', 4), ('j', 'D', 4), ('k', 'E', 4), ('l', 'F', 4), (';', 'G', 4),
    # qwertyuiop 行
    ('q', 'A', 3), ('w', 'G', 3), ('e', 'F', 3), ('r', 'E', 3), ('t', 'D', 3),
    ('y', 'C', 3), ('u', 'B', 4), ('i', 'A', 4), ('o', 'G', 4), ('p', 'F', 4)
]

def note_freq(note, octave):
    base_notes = ['C', 'C#', 'D', 'D#', 'E', 'F', 'F#', 'G', 'G#', 'A', 'A#', 'B']
    n = base_notes.index(note)
    midi_num = (octave + 1) * 12 + n
    return 440.0 * (2 ** ((midi_num - 69) / 12))

NOTES = {}
for key, note, octave in NOTES_LIST:
    NOTES[key] = note_freq(note, octave)

def generate_tone(frequency, duration=0.5, amplitude=4096):
    sample_rate = 44100
    t = np.linspace(0, duration, int(sample_rate * duration), endpoint=False)
    wave = amplitude * np.sin(2 * np.pi * frequency * t)
    stereo_wave = np.zeros((len(wave), 2), dtype=np.int16)
    stereo_wave[:, 0] = wave
    stereo_wave[:, 1] = wave
    return np.ascontiguousarray(stereo_wave)

sounds = {}
for key, freq in NOTES.items():
    wave = generate_tone(freq)
    sound = pygame.sndarray.make_sound(wave)
    sounds[key] = sound

key_states = {key: False for key in NOTES.keys()}

try:
    font = pygame.font.Font("/System/Library/Fonts/PingFang.ttc", 24)
except:
    try:
        font = pygame.font.Font("C:\\Windows\\Fonts\\msyh.ttc", 24)
    except:
        font = pygame.font.Font(None, 24)

running = True
clock = pygame.time.Clock()

while running:
    screen.fill(WHITE)

    for event in pygame.event.get():
        if event.type == pygame.QUIT:
            running = False
        elif event.type == pygame.KEYDOWN:
            if event.key == pygame.K_ESCAPE:
                running = False
            key = event.unicode.lower()
            if key in sounds and not key_states[key]:
                sounds[key].play()
                key_states[key] = True
        elif event.type == pygame.KEYUP:
            key = event.unicode.lower()
            if key in key_states:
                key_states[key] = False

    y = 30
    text_surface = font.render("键盘映射（蓝色为按下）：", True, BLACK)
    screen.blit(text_surface, (50, y))
    y += 40

    for i, (key, note, octave) in enumerate(NOTES_LIST):
        color = BLUE if key_states[key] else BLACK
        text = f"{key.upper()}: {note}{octave} ({NOTES[key]:.2f} Hz)"
        text_surface = font.render(text, True, color)
        screen.blit(text_surface, (70, y))
        y += 25

    y += 20
    text_surface = font.render("操作说明：按下对应键位即可发声，ESC退出。", True, RED)
    screen.blit(text_surface, (50, y))

    pygame.display.flip()
    clock.tick(60)

pygame.quit()
