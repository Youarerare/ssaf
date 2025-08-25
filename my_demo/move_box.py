import pygame
import sys


# 定义地图
level_map = [
    "#####",
    "# . #",
    "# $ #",
    "# @ #",
    "#####"
]

TILE_SIZE = 50
ROWS = len(level_map)
COLS = len(level_map[0])

# 颜色定义
COLOR_BG = (200, 200, 200)
COLOR_WALL = (100, 100, 100)
COLOR_PLAYER = (0, 0, 255)
COLOR_BOX = (255, 165, 0)
COLOR_TARGET = (0, 255, 0)

pygame.init()
screen = pygame.display.set_mode((COLS * TILE_SIZE, ROWS * TILE_SIZE))
pygame.display.set_caption("推箱子小游戏")

# 解析地图
def parse_map(level_map):
    boxes = []
    targets = []
    for y, row in enumerate(level_map):
        for x, char in enumerate(row):
            if char == '@':
                player = [x, y]
            elif char == '$':
                boxes.append([x, y])
            elif char == '.':
                targets.append([x, y])
            elif char == '*':
                boxes.append([x, y])
                targets.append([x, y])
            elif char == '+':
                player = [x, y]
                targets.append([x, y])
    return player, boxes, targets

player, boxes, targets = parse_map(level_map)

def is_wall(x, y):
    return level_map[y][x] == '#'

def is_box(x, y):
    return [x, y] in boxes

def is_target(x, y):
    return [x, y] in targets

def move(dx, dy):
    global player, boxes
    nx, ny = player[0] + dx, player[1] + dy
    if is_wall(nx, ny):
        return
    if [nx, ny] in boxes:
        bx, by = nx + dx, ny + dy
        if is_wall(bx, by) or [bx, by] in boxes:
            return
        boxes[boxes.index([nx, ny])] = [bx, by]
    player[0], player[1] = nx, ny

# ...前面代码保持不变...

def draw():
    screen.fill(COLOR_BG)
    for y, row in enumerate(level_map):
        for x, char in enumerate(row):
            rect = pygame.Rect(x * TILE_SIZE, y * TILE_SIZE, TILE_SIZE, TILE_SIZE)
            if char == '#':
                pygame.draw.rect(screen, COLOR_WALL, rect)
            elif [x, y] in targets:
                pygame.draw.rect(screen, COLOR_TARGET, rect)
    for box in boxes:
        rect = pygame.Rect(box[0] * TILE_SIZE + 5, box[1] * TILE_SIZE + 5, TILE_SIZE - 10, TILE_SIZE - 10)
        pygame.draw.rect(screen, COLOR_BOX, rect)
    rect = pygame.Rect(player[0] * TILE_SIZE + 10, player[1] * TILE_SIZE + 10, TILE_SIZE - 20, TILE_SIZE - 20)
    pygame.draw.rect(screen, COLOR_PLAYER, rect)
    pygame.display.flip()

def check_win():
    return all(box in targets for box in boxes)

# 游戏主循环
clock = pygame.time.Clock()
while True:
    for event in pygame.event.get():
        if event.type == pygame.QUIT:
            pygame.quit()
            sys.exit()
        elif event.type == pygame.KEYDOWN:
            if event.key == pygame.K_UP:
                move(0, -1)
            elif event.key == pygame.K_DOWN:
                move(0, 1)
            elif event.key == pygame.K_LEFT:
                move(-1, 0)
            elif event.key == pygame.K_RIGHT:
                move(1, 0)
    draw()
    if check_win():
        font = pygame.font.Font("simhei.ttf", 60)  # 加载支持中文的字体
        text = font.render("胜利!", True, (255, 0, 0))
        screen.blit(text, (TILE_SIZE, TILE_SIZE*2))
        pygame.display.flip()
        pygame.time.wait(3000)
        pygame.quit()
        sys.exit()
    clock.tick(30)
