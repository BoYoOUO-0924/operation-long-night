"""第二章：懸崖觀測站 生成器（沿用黑石海岸北端，第一章終點）。

docs/第二章劇本.md v3 的「地圖配置」：
  - 觀測站東側的岩脊挖平成「崖邊平台」，屋頂加探照燈座和上屋頂的樓梯，東牆開後門
  - 崖道：平台東南角 → 鐵階梯（往北下）→ 平台 L1（接線箱 A，檢查點 1）→ 崖道（往南下，中段 2 格寬的窄路）
          → 平台 L2（檢查點 2）→ 下段階梯（往北下）→ 海蝕洞
  - 西側雪山上的三個能量源線索（排熱口、電纜溝、山壁裂縫）和巨砲的位置（巨砲本體由 tools/build_ch02.py 用 block_display 做）

輸出：
  functions/build/ch02_set.mcfunction    平台、屋頂、海蝕洞、線索道具（每次開第二章都跑一次）
  functions/build/ch02_path.mcfunction   崖道（S4 會被炸掉，重來時再跑一次就還原）
  generators/out/cliff_post.json         錨點
座標都是絕對座標（用 execute positioned 0 0 0 執行）。
執行：cd generators; python cliff_post.py
"""
import json
import math
from pathlib import Path

from canvas import Canvas

ROOT = Path(__file__).resolve().parent.parent
HM = json.loads((ROOT / "generators/out/heightmap_ch01.json").read_text(encoding="utf-8"))
BC = json.loads((ROOT / "generators/out/blackstone_coast.json").read_text(encoding="utf-8"))


def g(x, z):
    x, z = int(round(x)), int(round(z))
    return HM["solid"][z - HM["z1"]][x - HM["x1"]]


A = {}
OBS = BC["observation_post"]              # 觀測站地板上一格 (22, 111, 1266)
OX, OY, OZ = OBS[0], OBS[1] - 1, OBS[2]   # OY = 地板方塊高度
FLOOR = OY + 1                            # 站立高度 111
ROOF = OY + 4                             # 屋頂方塊 114（站在 115）

# ================================================================ 1. 平台、屋頂、海蝕洞、線索
s = Canvas(seed=21)
# 1a. 崖邊平台：把觀測站東邊的岩脊挖平
TX1, TZ1, TX2, TZ2 = OX + 4, 1257, 40, 1275
for x in range(TX1, TX2 + 1):
    for z in range(TZ1, TZ2 + 1):
        top = g(x, z)
        for y in range(FLOOR, max(top, FLOOR) + 6):
            s.blocks[(x, y, z)] = "air"
        s.blocks[(x, OY, z)] = s.pick([("polished_andesite", 3), ("andesite", 2), ("gravel", 1)])()
        for y in range(OY - 3, OY):                         # 平台下方墊實（崖外的部分不往下灌）
            if g(x, z) >= y:
                continue
            s.blocks[(x, y, z)] = "stone"
# 平台東緣欄杆（留出鐵階梯入口）
for z in range(TZ1, TZ2 + 1):
    if z < 1273:
        s.blocks[(TX2, FLOOR, z)] = "iron_bars"
for x in range(TX1, TX2 + 1):
    s.blocks[(x, FLOOR, TZ1)] = "iron_bars"
A["terrace"] = [33, FLOOR, 1266]

# 1b. 後門（東牆中間）
s.blocks[(OX + 3, FLOOR, OZ)] = "air"
s.blocks[(OX + 3, FLOOR + 1, OZ)] = "air"
A["back_door"] = [OX + 4, FLOOR, OZ]

# 1c. 上屋頂：屋內北牆的梯子＋屋頂開口
for y in range(FLOOR, ROOF + 1):
    s.blocks[(OX, y, OZ - 2)] = "ladder[facing=south]"
# 屋頂矮牆
for x in range(OX - 3, OX + 4):
    for z in (OZ - 3, OZ + 3):
        s.blocks[(x, ROOF + 1, z)] = "smooth_stone_slab"
for z in range(OZ - 3, OZ + 4):
    s.blocks[(OX - 3, ROOF + 1, z)] = "smooth_stone_slab"
    s.blocks[(OX + 3, ROOF + 1, z)] = "smooth_stone_slab"
# 探照燈座
SEAT = [OX - 1, ROOF + 1, OZ + 1]                  # 站在燈後面、面向南邊的雪山
s.blocks[(SEAT[0], ROOF + 1, SEAT[2])] = "polished_deepslate"   # 踏台：站高一格，眼睛在燈頭後上方（不然整個畫面被燈頭擋住）
s.blocks[(SEAT[0], ROOF + 1, SEAT[2] + 1)] = "iron_block"
s.blocks[(SEAT[0], ROOF + 2, SEAT[2] + 1)] = "redstone_lamp[lit=true]"
A["seat"] = [SEAT[0] + 0.5, SEAT[1] + 1, SEAT[2] + 0.5]
A["lamp"] = [SEAT[0] + 0.5, ROOF + 2.5, SEAT[2] + 1.5]
A["roof"] = [OX, ROOF + 1, OZ]

# 1d. 海蝕洞（崖腳，入口朝東）
CAVE = (32, 1257, 40, 1268)
for x in range(CAVE[0], CAVE[2] + 1):
    for z in range(CAVE[1], CAVE[3] + 1):
        edge = min(x - CAVE[0], CAVE[2] - x + 3, z - CAVE[1], CAVE[3] - z)
        h = 3 + min(edge, 4) + s.rng.randint(0, 1)
        for y in range(64, 64 + h):
            s.blocks[(x, y, z)] = "air"
        s.blocks[(x, 63, z)] = s.pick([("sand", 3), ("gravel", 2), ("water", 1)])()
for x in range(41, 44):
    for z in range(1260, 1266):
        for y in range(64, 68):
            s.blocks[(x, y, z)] = "air"
        s.blocks[(x, 63, z)] = "sand"
A["cave"] = [35, 64, 1262]
A["cave_mouth"] = [42, 64, 1263]

# ================================================================ 2. 崖道（可還原）
p = Canvas(seed=22)
PATH_MAT = ["polished_deepslate_stairs", "polished_deepslate_slab", "polished_deepslate", "iron_bars", "chain"]
route = []           # 瞄準光走的路線（站立點，依序）


def cell(x, z, hh, solid_blk="polished_deepslate", slab="polished_deepslate_slab[type=bottom]"):
    """hh = 站立高度×2（半格精度）"""
    if hh % 2 == 0:
        y = hh // 2 - 1
        p.blocks[(x, y, z)] = solid_blk
    else:
        y = (hh - 1) // 2
        p.blocks[(x, y, z)] = slab
    for yy in range(y + 1, y + 5):
        p.blocks[(x, yy, z)] = "air"


def leg(xs, z0, z1, h0, h1, rail_x=None, stairs=None, narrow=None):
    """沿 z 從 z0 走到 z1，站立高度 h0 → h1。stairs = 樓梯面向（1:1 坡度用樓梯）"""
    step = 1 if z1 > z0 else -1
    n = abs(z1 - z0)
    for i in range(n + 1):
        z = z0 + i * step
        h = h0 + (h1 - h0) * i / n
        cols = xs if not (narrow and narrow[0] <= z <= narrow[1]) else narrow[2]
        for x in cols:
            if stairs:
                y = int(round(h)) - 1
                p.blocks[(x, y, z)] = f"polished_deepslate_stairs[facing={stairs}]"
                for yy in range(y + 1, y + 5):
                    p.blocks[(x, yy, z)] = "air"
            else:
                cell(x, z, int(round(h * 2)))
        if narrow and narrow[0] <= z <= narrow[1]:
            for x in xs:
                if x not in cols:                       # 窄路：靠崖那一側是岩壁
                    for yy in range(int(h) - 1, int(h) + 4):
                        p.blocks[(x, yy, z)] = "cobbled_deepslate"
        if rail_x is not None:
            p.blocks[(rail_x, int(math.floor(h)), z)] = "iron_bars"
        route.append((sum(cols) / len(cols) + 0.5, round(h, 2), z + 0.5))


def landing(x1, z1, x2, z2, h):
    for x in range(x1, x2 + 1):
        for z in range(z1, z2 + 1):
            cell(x, z, h * 2)


# 平台上：後門 → 鐵階梯頂
route += [(OX + 4.5, FLOOR, OZ + 0.5), (33.5, FLOOR, 1270.5), (40.5, FLOOR, 1274.5)]
L0 = (42, FLOOR, 1274)
landing(41, 1273, 43, 1276, FLOOR)
leg([41, 42, 43], 1274, 1258, FLOOR, FLOOR - 16, rail_x=44, stairs="south")           # 鐵階梯（往北下）
H1 = FLOOR - 16                                                                    # 95
landing(41, 1253, 45, 1257, H1)
A["l1"] = [43, H1, 1255]
A["box_a"] = [45, H1, 1254]
p.blocks[(45, H1, 1254)] = "lodestone"                                             # 接線箱 A（外觀，實際互動用 interaction）
p.blocks[(45, H1 + 1, 1254)] = "lightning_rod"
route.append((43.5, H1, 1255.5))
leg([41, 42, 43], 1258, 1290, H1, H1 - 16, rail_x=44, narrow=(1269, 1276, [42, 43]))   # 崖道（往南下，中段窄路）
H2 = H1 - 16                                                                       # 79
A["narrow"] = [42.5, H1 - 7, 1272.5]
landing(41, 1291, 46, 1294, H2)
A["l2"] = [43, H2, 1292]
route.append((44.5, H2, 1292.5))
leg([44, 45, 46], 1290, 1263, H2, 65, rail_x=47)                                   # 下段（往北下）
route += [(43.5, 64, 1263.5), (A["cave"][0] + 0.5, 64, A["cave"][2] + 0.5)]
A["route"] = route
A["path_mat"] = PATH_MAT
A["checkpoints"] = [[OX + 4.5, FLOOR, OZ + 0.5], [43.5, H1, 1255.5], [44.5, H2, 1292.5]]

# ================================================================ 3. 巨砲位置與三個能量源線索（西側雪山）
EYE = (A["seat"][0], SEAT[1] + 1.6, A["seat"][2])          # 巨砲和線索的位置用原本的眼睛高度算，不跟著踏台變


def los(b, skip=6):
    """從屋頂燈座的眼睛看到 b 的最小淨空（負數 = 被地形擋住）"""
    n = int(math.dist(EYE, b))
    m = 99
    for i in range(1, n):
        f = i / n
        x, y, z = (EYE[k] + (b[k] - EYE[k]) * f for k in range(3))
        if math.hypot(x - b[0], z - b[2]) < skip:
            continue
        m = min(m, y - g(x, z))
    return round(m, 1)


GX, GZ = -12, 1432
GY = g(GX, GZ) + 1
A["gun"] = [GX, GY, GZ]
A["lens_h"] = 16                     # 瞄準器在砲座上方幾格
print("巨砲瞄準器淨空：", los((GX, GY + A["lens_h"], GZ)))

# 三個線索要從屋頂看得到（西側雪山只有 x -30～-6 這一帶不被前面的山脊擋住），而且方向要分得開
# 線索 1：排熱口（崖壁上一排鐵柵，冒白煙）
VX, VZ = -18, 1438
VY = g(VX, VZ) + 1
for dx in range(-2, 3):
    for dy in range(0, 3):
        s.blocks[(VX + dx, VY + dy, VZ)] = "iron_bars" if dy else "polished_blackstone"
    s.blocks[(VX + dx, VY + 3, VZ)] = "polished_blackstone_slab"
A["vent"] = [VX + 0.5, VY + 1.5, VZ + 0.5]
# 線索 2：電纜溝（崖頂一條粗電纜通進山裡，接頭閃藍光）
cab = []
for i in range(0, 14):
    x, z = -6 - i * 0.75, 1444 - i * 0.6
    xi, zi = int(round(x)), int(round(z))
    y = g(xi, zi)
    s.blocks[(xi, y, zi)] = "black_concrete"
    cab.append((xi, y, zi))
jx, jy, jz = cab[0]
for dy in range(1, 3):
    s.blocks[(jx, jy + dy, jz)] = "sea_lantern" if dy == 2 else "polished_blackstone"
A["cable"] = [jx + 0.5, jy + 2.5, jz + 0.5]
# 線索 3：山壁接縫（一道裂縫，每 6 秒透出藍光）
CX, CZ = -27, 1408
CY = g(CX, CZ) + 1
for dy in range(0, 6):
    s.blocks[(CX, CY + dy, CZ)] = "black_concrete" if dy < 5 else "blackstone"
A["crack"] = [CX + 0.5, CY + 2.5, CZ + 0.5]
for k in ("vent", "cable", "crack"):
    print(f"{k} 淨空：", los(A[k], skip=3))

# 艦隊（第二章用 block_display 做，海平線上）
A["ships"] = [[165, 1300, "勇氣號"], [175, 1350, "北辰號"], [168, 1405, "鐵錨號"], [178, 1455, "海神號"]]
A["escorts"] = [[196, 1326], [199, 1380], [196, 1430]]
A["sniper"] = [36, g(36, 1284) + 1, 1284]
A["spawn_south"] = [10, g(10, 1290) + 1, 1290]
A["spawn_cliff"] = [44, H2, 1293]

# ================================================================ 輸出
FN = ROOT / "datapack/longnight/data/ln/functions/build"
n1 = s.write(FN / "ch02_set.mcfunction", "# 由 generators/cliff_post.py 自動產生：第二章平台、屋頂、海蝕洞、線索（execute positioned 0 0 0 執行）")
n2 = p.write(FN / "ch02_path.mcfunction", "# 由 generators/cliff_post.py 自動產生：第二章崖道（S4 炸掉後重跑就還原）")
(ROOT / "generators/out/cliff_post.json").write_text(json.dumps(A, ensure_ascii=False, indent=1), encoding="utf-8")
print(f"ch02_set：{n1} 行；ch02_path：{n2} 行；路線 {len(route)} 點")
