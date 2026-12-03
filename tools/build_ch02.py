"""第二章：海岸線的葬禮 —— 把 levels/ch02.json ＋ 懸崖觀測站錨點編譯成資料包函式。

執行：python tools/build_ch02.py
產生：datapack/longnight/data/ln/functions/ch02/**（請勿手動修改這些檔案）
劇本：docs/第二章劇本.md v3

階段（#stage ln，#run ln = 2 表示目前在第二章）：
  9 開場過場   1 接線（接線箱 A）   2 望遠鏡（標記三個能量源）   3 巨砲現身（過場）
  4 葬禮（探照燈照瞎瞄準器，三次充能）   5 連射（過場）   6 砲擊（沿崖道逃，瞄準光追）   7 海蝕洞（結尾）
"""
import json
import math
import shutil
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PACK = ROOT / "datapack/longnight/data/ln/functions"
OUT = PACK / "ch02"
NS = "ln:ch02"
A = json.loads((ROOT / "generators/out/cliff_post.json").read_text(encoding="utf-8"))
BC = json.loads((ROOT / "generators/out/blackstone_coast.json").read_text(encoding="utf-8"))
L = json.loads((ROOT / "levels/ch02.json").read_text(encoding="utf-8"))
HM = json.loads((ROOT / "generators/out/heightmap_ch01.json").read_text(encoding="utf-8"))
SPK = L["speakers"]
TPS = 20
FONT = "lnai:ui"
P = "@a[gamemode=adventure]"
DRESS_LATER = "schedule function ln:ch05/dress 2t replace"

files = {}


def fn(name, lines):
    files[name] = "# 由 tools/build_ch02.py 自動產生，請勿手動修改\n" + "\n".join(lines) + "\n"


def xyz(p):
    return " ".join(f"{v:.2f}".rstrip("0").rstrip(".") if isinstance(v, float) else str(v) for v in p[:3])


def jtext(obj):
    if isinstance(obj, list):
        obj = {"text": "", "font": FONT, "extra": obj}
    elif isinstance(obj, dict) and "font" not in obj:
        obj = {**obj, "font": FONT}
    return json.dumps(obj, ensure_ascii=False)


def surf(x, z):
    return HM["solid"][int(z) - HM["z1"]][int(x) - HM["x1"]] + 1


def norm(text):
    return text.replace("：", ": ").replace("！", "! ").replace("，", ", ").replace("？", "? ")\
        .replace("（", " (").replace("）", ") ").strip()   # 全形「（」在字型裡畫不出來


SUB_COLOR = {"aqua": "#7FC8D8", "gold": "#E0B050", "green": "#8CC08C", "gray": "#B4B4B4",
             "dark_red": "#D05050", "yellow": "#FFB020", "dark_aqua": "#5BA8B0", "white": "#E4E2DA"}


def say_line(who, text):
    text = norm(text).strip()
    color = SPK.get(who, "white")
    if who == "目標":
        return [f"tellraw @a {jtext([{'text': '▶ 目標：', 'color': color, 'bold': True}, {'text': text, 'color': 'white'}])}",
                f"lnhud objective @a {text}",
                "execute as @a at @s run playsound lnai:sfx.objective master @s ~ ~ ~ 0.8 1"]
    if who == "提示":
        return [f"tellraw @a {jtext([{'text': '（提示）', 'color': color}, {'text': text, 'color': 'gray', 'italic': True}])}"]
    dur = max(70, min(240, 40 + len(text) * 5))
    hexc = SUB_COLOR.get(color, "#E4E2DA").lstrip("#")
    return [f'lnhud say @a {hexc} {dur} "{who}" {text}']


def dialogue(key, clock="#t"):
    lines = []
    for d in L["dialogue"][key]:
        t = int(d["at"] * TPS)
        for cmd in say_line(d["who"], d["text"]):
            lines.append(f"execute if score {clock} ln matches {t} run {cmd}")
    fn(f"dlg/{key}", lines)
    return int(max(d["at"] for d in L["dialogue"][key]) * TPS)


def event(key):
    start = []
    for i, d in enumerate(L["dialogue"][key]):
        name = f"evdlg/{key}_{i}"
        fn(name, say_line(d["who"], d["text"]))
        t = int(d["at"] * TPS)
        start.append(f"function {NS}/{name}" if t == 0 else f"schedule function {NS}/{name} {t}t append")
    fn(f"evdlg/{key}", start)
    return f"function {NS}/evdlg/{key}"


def bossbar(name, color="yellow"):
    return [f"bossbar set ln:obj name {jtext({'text': name})}", f"bossbar set ln:obj color {color}"]


def goto(stage):
    return [f"scoreboard players set #stage ln {stage}", "scoreboard players set #t ln 0"]


def label(tag, p, text, color="#F0A040", scale=2.0, dy=1.6):
    return (f'summon text_display {p[0] + 0.5} {p[1] + dy} {p[2] + 0.5} {{Tags:["ln","{tag}"],billboard:"center",see_through:1b,'
            f"transformation:{{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[{scale}f,{scale}f,{scale}f]}},"
            f"brightness:{{sky:15,block:15}},background:1711276032,view_range:8f,text:'{jtext({'text': text, 'color': color})}'}}")


def button(tag, p, w=1.4, h=1.8):
    return f'summon interaction {p[0]} {p[1]} {p[2]} {{Tags:["ln","{tag}"],width:{w}f,height:{h}f,response:1b}}'


def disp(pos, block, tags, tr, sc, rot=(0, 0), br=15, extra="", vr=8):
    """block_display：tr = 平移、sc = 大小（模型座標，+z = 面向）"""
    tg = ",".join(f'"{t}"' for t in ["ln", *tags])
    return (f"summon block_display {xyz(pos)} {{Tags:[{tg}],Rotation:[{rot[0]:.1f}f,{rot[1]:.1f}f],view_range:{vr}f,"
            f"brightness:{{sky:{br},block:{br}}},block_state:{{Name:\"minecraft:{block}\"}},{extra}"
            f"transformation:{{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],"
            f"translation:[{tr[0]}f,{tr[1]}f,{tr[2]}f],scale:[{sc[0]}f,{sc[1]}f,{sc[2]}f]}}}}")


def boom(p, big=True, vol=6):
    return [f"particle minecraft:{'explosion_emitter' if big else 'explosion'} {xyz(p)} 1 1 1 0 {2 if big else 6} force @a",
            f"particle minecraft:large_smoke {xyz(p)} 1.5 1.5 1.5 0.05 40 force @a",
            f"particle minecraft:lava {xyz(p)} 1 1 1 0 20 force @a",
            f"playsound lnai:sfx.boom master @a {xyz(p)} {vol} 0.9",
            f"playsound minecraft:entity.generic.explode master @a {xyz(p)} {vol * 0.7:.1f} 0.7"]


def yaw_to(src, dst):
    return -math.degrees(math.atan2(dst[0] - src[0], dst[2] - src[2]))


def line(a, b, step, particle, extra="0 0 0 0 1"):
    n = max(1, int(math.dist(a, b) / step))
    return [f"particle {particle} {a[0] + (b[0] - a[0]) * i / n:.1f} {a[1] + (b[1] - a[1]) * i / n:.1f} {a[2] + (b[2] - a[2]) * i / n:.1f} {extra} force @a"
            for i in range(n + 1)]


def shot_beam(a, b, tag="c2_shot"):
    """巨砲的射擊光束：從 a 到 b 的發光長條（幾 tick 後用 beam_off 收掉）"""
    yaw = yaw_to(a, b)
    pitch = -math.degrees(math.atan2(b[1] - a[1], math.hypot(b[0] - a[0], b[2] - a[2])))
    d = math.dist(a, b)
    return [disp(a, "light_blue_stained_glass", [tag], (-0.9, -0.9, 0), (1.8, 1.8, round(d, 1)), rot=(yaw, pitch),
                 extra="Glowing:1b,glow_color_override:6737151,", vr=16),
            disp(a, "sea_lantern", [tag], (-0.35, -0.35, 0), (0.7, 0.7, round(d, 1)), rot=(yaw, pitch), vr=16)]


# ================================================================== 地點
OBS = A["checkpoints"][0]
OP_IN = (BC["observation_post"][0] + 0.5, BC["observation_post"][1], BC["observation_post"][2] + 0.5)
SEAT = A["seat"]
LAMP = A["lamp"]
BOX = A["box_a"]
L1, L2 = A["l1"], A["l2"]
GX, GY, GZ = A["gun"]
PIV = (GX + 0.5, GY, GZ + 0.5)
LENS_H = A["lens_h"]
SHIPS = A["ships"]
ESC = A["escorts"]
VAN = (141, 1386, "雷霆號")                     # 先鋒艦：巨砲現身後第一發就打沉它（在砲口正前方，巨砲不用轉）
CAVE = A["cave"]
HIDE_DY = 28                                   # 巨砲現身前埋在地下幾格
FLEET_C = (172, 1377)
YAW0 = yaw_to(PIV, (FLEET_C[0], 0, FLEET_C[1]))
SHIP_YAW = [yaw_to(PIV, (x, 0, z)) for x, z, _ in SHIPS]
YAW_OP = yaw_to(PIV, OBS)
MUZ = 56                                       # 砲口在砲座前方幾格
LENS_LOCAL = (0, LENS_H, -1)


def muzzle(yaw):
    r = math.radians(yaw)
    return (PIV[0] - math.sin(r) * MUZ, GY + 11, PIV[2] + math.cos(r) * MUZ)


# ================================================================== 隊友
ALLIES = [("ln_baiya", "白鴉", "aqua", "ln_baiya", 1, (23.5, 111, 1267.5)),
          ("ln_tank", "戰車", "gold", "ln_tank", 2, (23.4, 111, 1264.6)),
          ("ln_fox", "狐狸", "green", "ln_fox", 3, (21.2, 111, 1264.8))]


def summon_ally(tag, name, color, template, slot, pos):
    nbt = (f'{{template:"{template}",CustomName:\'{jtext({"text": name, "color": color})}\',CustomNameVisible:1b,'
           f'Invulnerable:1b,PersistenceRequired:1b,Tags:["ln","ln_ally","{tag}","ln_new","ln_dress"],'
           f'ForgeData:{{ln_side:"blue",ln_follow:1b,ln_slot:{slot},ln_hunt:24}}}}')
    return f"summon tacznpcs:npc {xyz(pos)} {nbt}"


fn("spawn_allies", [summon_ally(*a) for a in ALLIES] + [
    "team join ln_blue @e[tag=ln_new]",
    "effect give @e[tag=ln_new] glowing infinite 0 true",
    "tag @e[tag=ln_new] remove ln_new",
    DRESS_LATER,
])
fn("allies_to", ["tp @e[tag=ln_ally] @s"])

# ================================================================== 敵人
SPAWN = {"south": A["spawn_south"], "cliff": A["spawn_cliff"]}
TPL = ["red_assault", "red_support", "red_cqb", "red_assault"]


def enemy(pos, tpl, slot, wp, hunt=40, tag="c2_e", wpr=3):
    return (f'summon tacznpcs:npc {xyz(pos)} {{template:"{tpl}",PersistenceRequired:1b,Tags:["ln","ln_enemy","ln_dress","{tag}","ln_new"],'
            f'ForgeData:{{ln_side:"red",ln_slot:{slot},ln_hunt:{hunt},ln_wp:[I;{int(wp[0])},{int(wp[1])},{int(wp[2])}],ln_wpr:{wpr}}}}}')


for nm, pos in SPAWN.items():
    fn(f"sq/{nm}", [
        *[f"execute if score #alive ln < #max ln run {enemy(pos, TPL[i], i, OBS)}" for i in range(2)],
        f"execute if score #extra ln matches 1.. if score #alive ln < #max ln run {enemy(pos, TPL[2], 2, OBS)}",
        *([f"spreadplayers {pos[0]} {pos[2]} 1 4 false @e[tag=ln_new]"] if nm == "south" else []),
        "team join ln_red @e[tag=ln_new]", "tag @e[tag=ln_new] remove ln_new", DRESS_LATER,
        "execute store result score #alive ln if entity @e[tag=ln_enemy]",
    ])
fn("set_max", [
    "execute store result score #players ln if entity @a[gamemode=adventure]",
    "execute if score #players ln matches ..0 run scoreboard players set #players ln 1",
    "scoreboard players operation #max ln = #players ln",
    "scoreboard players set #k ln 2",
    "scoreboard players operation #max ln *= #k ln",
    "scoreboard players add #max ln 2",
])

# ================================================================== 艦隊（block_display，可以沉、可以斷成兩截）
BIG = [  # (方塊, 平移, 大小, 半邊 bow/stern, 是燈)
    ("blackstone", (-2.5, -4, -14), (5, 6, 14), "bow", 0), ("blackstone", (-2.5, -4, 0), (5, 6, 14), "stern", 0),
    ("deepslate_tiles", (-2.5, 2, -13), (5, 0.5, 13), "bow", 0), ("deepslate_tiles", (-2.5, 2, 0), (5, 0.5, 13), "stern", 0),
    ("blackstone", (-1.5, 2.5, -9.5), (3, 1.5, 3), "bow", 0), ("polished_basalt", (-0.3, 3, -13), (0.6, 0.6, 3.6), "bow", 0),
    ("deepslate_bricks", (-1.5, 2.5, 1), (3, 4, 5), "stern", 0), ("ochre_froglight", (-1.6, 5, 1.2), (3.2, 0.7, 4.6), "stern", 1),
    ("polished_deepslate", (-0.6, 2.5, 7), (1.2, 3.5, 1.5), "stern", 0), ("iron_bars", (-0.2, 6.5, 2.5), (0.4, 4.5, 0.4), "stern", 0),
    ("redstone_lamp[lit=true]", (-0.4, 11, 2.3), (0.8, 0.8, 0.8), "stern", 1), ("blackstone", (-1.5, 2.5, 9), (3, 1.5, 3), "stern", 0),
    ("sea_lantern", (-0.4, 2.5, -13.8), (0.8, 0.8, 0.8), "bow", 1), ("shroomlight", (-0.4, 2.5, 13), (0.8, 0.8, 0.8), "stern", 1),
]
SMALL = [("blackstone", (-1.5, -2, -7), (3, 3.5, 14), 0), ("deepslate_bricks", (-1, 1.5, -1), (2, 2, 3), 0),
         ("ochre_froglight", (-1.05, 2.6, -0.8), (2.1, 0.5, 2.6), 1), ("sea_lantern", (-0.3, 1.5, -6.9), (0.6, 0.6, 0.6), 1),
         ("iron_bars", (-0.15, 3.5, 0.5), (0.3, 2.5, 0.3), 0), ("redstone_lamp[lit=true]", (-0.3, 6, 0.35), (0.6, 0.6, 0.6), 1)]


def block_name(b):
    if "[" in b:
        name, props = b[:-1].split("[")
        kv = ",".join(f'{k}:"{v}"' for k, v in (p.split("=") for p in props.split(",")))
        return name, f"Properties:{{{kv}}}"
    return b, ""


def ship_disp(pos, block, tags, tr, sc, lit):
    name, props = block_name(block)
    tg = ",".join(f'"{t}"' for t in ["ln", "c2_fleet", *tags])
    state = f'block_state:{{Name:"minecraft:{name}"' + (f",{props}" if props else "") + "}"
    br = 15 if lit else 3
    return (f"summon block_display {xyz(pos)} {{Tags:[{tg}],view_range:10f,brightness:{{sky:{br},block:{br}}},{state},"
            f"transformation:{{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[{tr[0]}f,{tr[1]}f,{tr[2]}f],scale:[{sc[0]}f,{sc[1]}f,{sc[2]}f]}}}}")


fleet = []
for k, (x, z, _) in enumerate(SHIPS + [VAN], start=1):
    for blk, tr, sc, half, lit in BIG:
        tags = [f"c2_ship{k}", f"c2_{half}{k}"] + ([f"c2_lamp{k}"] if lit else [])
        fleet.append(ship_disp((x + 0.5, 62, z + 0.5), blk, tags, tr, sc, lit))
for k, (x, z) in enumerate(ESC, start=1):
    for blk, tr, sc, lit in SMALL:
        fleet.append(ship_disp((x + 0.5, 62, z + 0.5), blk, [f"c2_esc{k}"], tr, sc, lit))
# 第一章用方塊蓋的艦隊拿掉（第二章換成可以動的 block_display；第一章開始時會自己重蓋）
clear_old = []
for x, z in [(165, 1300), (175, 1350), (168, 1405), (178, 1455)]:
    clear_old += [f"fill {x - 3} 63 {z - 16} {x + 3} 76 {z + 16} air", f"fill {x - 3} 56 {z - 16} {x + 3} 62 {z + 16} water"]
fn("fleet", clear_old + fleet)

# 沉船：bow／stern 各自往上翹、慢慢沉，燈一盞一盞熄滅（#sk1～#sk4 計時；#sk5 是過場裡被打沉的先鋒艦）
for k, (x, z, _) in enumerate(SHIPS + [VAN], start=1):
    c = (x + 0.5, 63, z + 0.5)
    fn(f"sink{k}", [
        "scoreboard players add #sk%d ln 1" % k,
        f"execute as @e[tag=c2_bow{k}] at @s run tp @s ~ ~-0.035 ~-0.01 ~ ~0.22",
        f"execute as @e[tag=c2_stern{k}] at @s run tp @s ~ ~-0.035 ~0.01 ~ ~-0.22",
        f"execute if score #sk{k} ln matches ..150 run particle minecraft:flame {xyz(c)} 2 2 6 0.02 10 force @a",
        f"execute if score #sk{k} ln matches ..190 run particle minecraft:large_smoke {c[0]} 68 {c[2]} 2 3 6 0.03 8 force @a",
        f"execute if score #sk{k} ln matches 25 run kill @e[tag=c2_lamp{k},limit=2,sort=random]",
        f"execute if score #sk{k} ln matches 60 run kill @e[tag=c2_lamp{k},limit=1,sort=random]",
        f"execute if score #sk{k} ln matches 100 run kill @e[tag=c2_lamp{k}]",
        f"execute if score #sk{k} ln matches 100 run particle minecraft:explosion_emitter {xyz(c)} 3 1 6 0 2 force @a",
        f"execute if score #sk{k} ln matches 100 run playsound lnai:sfx.boom master @a {xyz(c)} 10 0.5",
        f"execute if score #sk{k} ln matches 240.. run kill @e[tag=c2_ship{k}]",
        f"execute if score #sk{k} ln matches 240.. run scoreboard players set #sk{k} ln -1",
    ])
# 護衛艇脫離：轉向東邊、開進霧裡
for k in range(1, 4):
    fn(f"flee{k}", [
        f"scoreboard players add #ek{k} ln 1",
        f"execute if score #ek{k} ln matches ..60 as @e[tag=c2_esc{k}] at @s run tp @s ~0.05 ~ ~-0.1 ~-1.5 ~",
        f"execute if score #ek{k} ln matches 61.. as @e[tag=c2_esc{k}] at @s run tp @s ^ ^ ^0.1",
        f"execute if score #ek{k} ln matches 61.. as @e[tag=c2_esc{k}] at @s run particle minecraft:cloud ^ ^ ^-7 0.6 0.2 0.6 0.02 2 force @a",
        f"execute if score #ek{k} ln matches 260.. run scoreboard players set #ek{k} ln -1",
    ])

# ================================================================== 巨砲（block_display，全部疊在同一個樞紐上一起轉）
# 模型座標：+z 朝砲口、y 從地面算起。實體一開始就放在最終高度，用 transformation 往下藏 HIDE_DY 格，
# 升起用 transformation 補間（1.20.1 的 tp 沒有補間，會一格一格跳）。
# 角色：body 機身（月光冷色）、lit 常亮、strip1～7 能量燈條（升起後由後往前依序亮）、red 警示燈、
#       glow 砲管能量芯（充能時變亮）、lensglass／lenscore 瞄準鏡頭（上鎖後才亮，照瞎時變白）
BAR_Z0, BAR_L = 2, 52                          # 砲管從 z=2 到 z=54
STRIP_Z = [2, 9.5, 17, 24.5, 32, 39.5, 47]     # 七段燈條（每段 7 格）
TURRET = [
    # 砲座：兩層鼓狀底座＋側邊電容鰭片
    ("polished_deepslate", (-8, 0, -10), (16, 7, 18), "body"),
    ("light_gray_concrete", (-8.15, 5.2, -10.15), (16.3, 0.5, 18.3), "body"),
    ("deepslate_tiles", (-7, 7, -9), (14, 4, 15), "body"),
    ("gray_concrete", (-9.5, 3, -6), (1.5, 7, 10), "body"),
    ("gray_concrete", (8, 3, -6), (1.5, 7, 10), "body"),
    ("cyan_terracotta", (-9.6, 4, -5), (0.2, 5, 8), "strip1"),
    ("cyan_terracotta", (9.4, 4, -5), (0.2, 5, 8), "strip1"),
    # 瞄準鏡頭（砲管後段上方）
    ("deepslate_tiles", (-1.5, 11, -3), (3, 2, 3), "body"),
    ("polished_deepslate", (-4, LENS_H - 3.5, -4), (8, 7, 5), "body"),
    ("gray_concrete", (-4.4, LENS_H + 3.5, -4.2), (8.8, 0.6, 6.4), "body"),
    ("gray_stained_glass", (-3, LENS_H - 2.8, 1), (6, 5.6, 0.4), "lensglass"),
    ("black_concrete", (-2, LENS_H - 1.8, 0.8), (4, 3.6, 0.3), "lenscore"),
    # 警示燈：砲座四角
    *[("redstone_lamp[lit=false]", (x, 6.6, z), (0.9, 0.9, 0.9), "red") for x in (-8.45, 7.55) for z in (-10.45, 7.55)],
]
BARREL = [   # 藏在山裡時砲管整根縮進砲座後方（往後 RETRACT 格），上鎖前才往前伸出來
    # 砲管：上下兩條導軌夾著能量芯
    ("polished_blackstone", (-2.5, 7.5, 0), (5, 2, 46), "body"),
    ("gray_concrete", (-4.5, 9, BAR_Z0), (2.5, 4.5, BAR_L), "body"),
    ("gray_concrete", (2, 9, BAR_Z0), (2.5, 4.5, BAR_L), "body"),
    ("light_gray_concrete", (-4.5, 13.5, BAR_Z0), (2.5, 0.4, BAR_L), "body"),
    ("light_gray_concrete", (2, 13.5, BAR_Z0), (2.5, 0.4, BAR_L), "body"),
    ("light_blue_stained_glass", (-2, 9.6, BAR_Z0 + 1), (4, 3.3, BAR_L - 1), "glow"),
    *[("polished_deepslate", (-5.5, 8.2, zz), (11, 6.2, 1.4), "body") for zz in (13, 24, 35, 46)],
    # 砲口
    ("polished_deepslate", (-5.5, 8, 54), (11, 7, 3.5), "body"),
    ("cyan_terracotta", (-2.5, 9.8, 57.45), (5, 3, 0.1), "strip7"),
    ("redstone_lamp[lit=false]", (-0.5, 15, 55), (1, 1, 1), "red"),
]
# 能量燈條：兩條導軌外側各一條，分七段
for i, z0 in enumerate(STRIP_Z, start=1):
    for x in (-4.65, 4.45):
        BARREL.append(("cyan_terracotta", (x, 10.6, z0), (0.2, 1.2, 7), f"strip{i}"))
GUN = TURRET + BARREL
N_TURRET = len(TURRET)
RETRACT = 42
BODY_BR = (14, 0)                              # 機身亮度（天光, 方塊光）：月光冷色，不要暖黃
LENS_GLOW = "Glowing:1b,glow_color_override:6737151,"


def gun_part(n, y, blk, tr, sc, role):
    name, props = block_name(blk)
    tg = ["ln", "c2_gun", f"c2_gp{n}", f"c2_{role}"] + (["c2_strip"] if role.startswith("strip") else []) + (["c2_lensface"] if role.startswith("lens") else [])
    tags = ",".join(f'"{t}"' for t in tg)
    sky, bl = BODY_BR if role == "body" else (15, 15)
    state = f'block_state:{{Name:"minecraft:{name}"' + (f",{props}" if props else "") + "}"
    return (f"summon block_display {PIV[0]} {y} {PIV[2]} {{Tags:[{tags}],Rotation:[{YAW0:.1f}f,0f],view_range:12f,"
            f"brightness:{{sky:{sky},block:{bl}}},{state},"
            f"transformation:{{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],"
            f"translation:[{tr[0]}f,{tr[1] - HIDE_DY}f,{tr[2] - (RETRACT if n >= N_TURRET else 0)}f],scale:[{sc[0]}f,{sc[1]}f,{sc[2]}f]}}}}")


def gun_spawn():
    out = [f'summon marker {PIV[0]} {GY} {PIV[2]} {{Tags:["ln","c2_gun","c2_pivot"],Rotation:[{YAW0:.1f}f,0f]}}',
           f'summon marker {PIV[0]} {GY + LENS_H} {PIV[2]} {{Tags:["ln","c2_lens"]}}']
    return out + [gun_part(n, GY, *p) for n, p in enumerate(GUN)]


def gun_pose(dy, dur, back, parts=None):
    """模型移到 地面 + dy 的高度（砲管再往後縮 back 格），dur tick 補間過去"""
    return [f"data merge entity @e[tag=c2_gp{n},limit=1] {{start_interpolation:0,interpolation_duration:{dur},"
            f"transformation:{{translation:[{tr[0]}f,{tr[1] + dy}f,{tr[2] - (back if n >= N_TURRET else 0)}f]}}}}"
            for n, (_, tr, _, _) in enumerate(GUN) if parts is None or n in parts]


fn("gun_hidden", gun_spawn())
fn("gun_rise_fast", gun_pose(-4, 50, RETRACT))  # 第二段：猛地衝出地面（砲管還縮在後面）
fn("gun_rise_lock", gun_pose(0, 16, RETRACT))   # 第三段：頂到位
fn("gun_extend", gun_pose(0, 24, 0, range(N_TURRET, len(GUN))))   # 砲管往前伸出來
fn("gun_up", gun_pose(0, 0, 0))                 # 直接到位（測試用）
for i in range(1, 8):
    fn(f"gun_strip{i}", [f'execute as @e[tag=c2_strip{i}] run data merge entity @s {{block_state:{{Name:"minecraft:sea_lantern"}},brightness:{{sky:15,block:15}}}}'])
fn("gun_lens_on", [
    f'execute as @e[tag=c2_lensglass] run data merge entity @s {{block_state:{{Name:"minecraft:light_blue_stained_glass"}},{LENS_GLOW}brightness:{{sky:15,block:15}}}}',
    'execute as @e[tag=c2_lenscore] run data merge entity @s {block_state:{Name:"minecraft:sea_lantern"}}',
])
fn("gun_red", ['execute as @e[tag=c2_red] run data merge entity @s {block_state:{Name:"minecraft:redstone_lamp",Properties:{lit:"true"}}}'])
fn("gun_red_off", ['execute as @e[tag=c2_red] run data merge entity @s {block_state:{Name:"minecraft:redstone_lamp",Properties:{lit:"false"}}}'])
fn("lens_follow", [f"execute as @e[tag=c2_pivot] at @s run tp @e[tag=c2_lens] ^{LENS_LOCAL[0]} ^{LENS_LOCAL[1]} ^{LENS_LOCAL[2]}"])
SHIELD_D = MUZ + 16
SHIELD_P = (PIV[0] - math.sin(math.radians(YAW0)) * SHIELD_D, GY + 14, PIV[2] + math.cos(math.radians(YAW0)) * SHIELD_D)

# ================================================================== 探照燈（屋頂，玩家站上去，光束跟著視線轉）
BEAM_SEG = [(0, 20, 0.7, 15, "white"), (20, 40, 1.1, 12, "white"), (60, 50, 1.6, 9, "light_gray"),
            (110, 50, 2.2, 6, "light_gray"), (160, 40, 2.8, 4, "gray")]


SPOT_D = round(math.dist((SEAT[0], SEAT[1] + 1.6, SEAT[2]), (GX + 0.5, GY + LENS_H, GZ + 0.5)))   # 光圈畫在巨砲的距離


def beam_spawn():
    # 光束一開始收在地下（S4 坐上探照燈、或沒人操作時才由 light 擺出來），過場和前兩段才不會被白色光柱擋住
    return [disp((LAMP[0], 40, LAMP[2]), "white_stained_glass", ["c2_spot"], (-2.5, -2.5, 0), (5, 5, 0.15), br=15, vr=16)] + [disp((LAMP[0], 40, LAMP[2]), f"{col}_stained_glass", ["c2_beam"], (-w / 2, -w / 2, z0), (w, w, ln), rot=(30, -10), br=br, vr=12)
            for z0, ln, w, br, col in BEAM_SEG]


# ================================================================== 流程
fn("cleanup", [
    "kill @e[tag=ln]",
    "lnhud music @a stop 60",
    "lnhud ambient @a stop 60",
    "scoreboard players set #stage ln 0",
    "scoreboard players set #run ln 0",
    "bossbar set ln:obj visible false",
    "effect clear @a",
    "tag @a remove c2_op",
    "clear @a minecraft:spyglass",
    "lnhud objective @a",
    "lnhud waypoint @a clear",
    "gamerule naturalRegeneration true",
    f"schedule clear {NS}/to_lobby",
    f"schedule clear {NS}/outro",
])
REFILL = [f"clear {P}", "function ln:ch01/loadout", f"execute if score #scope ln matches 1 run item replace entity {P} hotbar.5 with minecraft:spyglass",
          f"effect give {P} instant_health 1 9 true", f"tellraw @a {jtext({'text': '[長夜] 補給已重新發放。', 'color': 'gray'})}"]
RADAR_BOXES = [BC["radar_a_box"], BC["radar_b_box"], BC["radar_c_box"], BC["radome_box"]]
BOX_W = BC["box"]
fn("start", [
    "function ln:ch05/cleanup",
    "function ln:ch01/cleanup",
    f"function {NS}/cleanup",
    "forceload add -48 1240 207 1470",
    "execute positioned 0 0 0 run function ln:build/coast_battery",
    *[f"fill {b[0]} {b[1]} {b[2]} {b[3]} {b[4]} {b[5]} air" for b in RADAR_BOXES],     # 雷達在第一章已經炸掉了
    "execute positioned 0 0 0 run function ln:build/ch02_set",
    "execute positioned 0 0 0 run function ln:build/ch02_path",
    "kill @e[type=item]",
    "time set 18000",
    "weather clear 1000000",
    "scoreboard objectives add ln_snk minecraft.custom:minecraft.sneak_time",
    "scoreboard objectives add ln_dmg minecraft.custom:minecraft.damage_taken",
    "scoreboard objectives add ln_cp dummy",
    "gamemode adventure @a",
    "gamerule naturalRegeneration false",
    "effect give @a instant_health 1 9 true",
    "team join ln_blue @a",
    "clear @a",
    "function ln:ch01/loadout",
    f"tp @a {xyz(OP_IN)} 180 0",
    f"spawnpoint @a {int(OP_IN[0])} {int(OP_IN[1])} {int(OP_IN[2])}",
    f"function {NS}/spawn_allies",
    f"function {NS}/pids",
    f"function {NS}/fleet",
    f"function {NS}/gun_hidden",
    *beam_spawn(),
    "bossbar set ln:obj players @a",
    "bossbar set ln:obj visible false",
    "scoreboard players set #scope ln 0",
    "scoreboard players set #esc ln 0",
    *[f"scoreboard players set #sk{k} ln 0" for k in range(1, 6)],
    *[f"scoreboard players set #ek{k} ln 0" for k in range(1, 4)],
    "scoreboard players set #run ln 2",
    "scoreboard players set #inch ln 1",
    *goto(9),
    "lnhud tint @a 00000000 30",
    "lnhud cutscene @a ln:ch02_intro",
    "lnhud music @a ch01_infil 60",
])
fn("stop", [f"function {NS}/cleanup", "gamemode creative @a", "scoreboard players set #inch ln 0",
            f"tellraw @a {jtext({'text': '[長夜] 已中止第二章。', 'color': 'red'})}"])

# 戰場餘燼（砲台還在燒）
FIRES = [(22, 128, 1300), (12, 123, 1340), (18, 127, 1318), (50, 109, 1372)]
embers = []
for (x, y, z) in FIRES:
    embers += [f"particle minecraft:campfire_signal_smoke {x} {y} {z} 1 0.5 1 0.02 1 force @a",
               f"particle minecraft:flame {x} {y} {z} 1.2 0.4 1.2 0.02 3 force @a"]
fn("embers", embers)
# 山裡的低頻嗡鳴、三個線索的動態
clue_fx = [
    "scoreboard players operation #tm ln = #t ln", "scoreboard players set #k ln 120", "scoreboard players operation #tm ln %= #k ln",
    f"particle minecraft:campfire_cosy_smoke {xyz(A['vent'])} 1.4 0.6 0.2 0.03 3 force @a",
    f"particle minecraft:electric_spark {xyz(A['cable'])} 0.4 0.4 0.4 0.2 3 force @a",
    f"execute if score #tm ln matches 0 run summon block_display {A['crack'][0]} {A['crack'][1] - 2.5} {A['crack'][2]} "
    '{Tags:["ln","c2_crackglow"],brightness:{sky:15,block:15},view_range:12f,block_state:{Name:"minecraft:light_blue_stained_glass"},Glowing:1b,glow_color_override:6737151,'
    "transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.6f,0f,-0.6f],scale:[1.2f,5.2f,1.2f]}}",
    f"execute if score #tm ln matches 0 run particle minecraft:electric_spark {xyz(A['crack'])} 0.5 2 0.5 0.4 40 force @a",
    "execute if score #tm ln matches 30 run kill @e[tag=c2_crackglow]",
]
fn("clue_fx", clue_fx)

# ---- 開場過場結束 → 1 接線
fn("begin", [
    *goto(1),
    "bossbar set ln:obj visible true",
    *bossbar("目標：修好被切斷的接線箱"),
    "bossbar set ln:obj max 1", "bossbar set ln:obj value 1",
    f"function {NS}/set_max",
    "scoreboard players set #rep ln 0",
    "scoreboard players set #fixed ln 0",
    "scoreboard players set #nearbox ln 0",
    f"lnhud waypoint @a {xyz(BOX)}",
    button("c2_boxbtn", (BOX[0] + 0.5, BOX[1], BOX[2] + 0.5), 1.4, 1.8),
    label("c2_boxlbl", BOX, "接線箱（右鍵修理）", "#7FD8FF", dy=2.2),
    f"function {NS}/saboteurs",
])
SAB = [(43, 1256), (41, 1254), (42, 1261), (43, 1265)]
sab = []
for i, (x, z) in enumerate(SAB):
    y = L1[1] if z <= 1257 else L1[1] - (z - 1257) // 2
    cmd = enemy((x + 0.5, y, z + 0.5), TPL[i], i, (x, y, z), hunt=20, tag="c2_sab", wpr=2)
    if i == 3:
        cmd = f"execute if score #players ln matches 3.. run {cmd}"
    sab.append(cmd)
sab += ["team join ln_red @e[tag=ln_new]", "tag @e[tag=ln_new] remove ln_new", DRESS_LATER]
fn("saboteurs", sab)
dialogue("s1")
REP = 4 * TPS
fn("s1", [
    f"function {NS}/dlg/s1",
    f"function {NS}/embers",
    "execute if score #t ln matches 60 as @a at @s run playsound lnai:sfx.scanner_pulse master @s ~ ~ ~ 0.7 1",
    "execute if score #t ln matches 60 run effect give @e[tag=c2_sab] glowing 8 0 true",
    f"execute if score #t ln matches 60 run particle minecraft:electric_spark {xyz(BOX)} 0.6 1 0.6 0.3 80 force @a",
    f"execute if score #nearbox ln matches 0 positioned {xyz(BOX)} if entity {P.replace(']', ',distance=..22]')} run function {NS}/near_box",
    f"execute if score #t ln matches 1200 if score #fixed ln matches 0 run {event('evt_s1_hint')}",
    f"execute as @e[tag=c2_boxbtn] if data entity @s interaction run function {NS}/box_click",
    f"execute if score #rep ln matches 1.. run function {NS}/repair",
])
fn("near_box", ["scoreboard players set #nearbox ln 1", event("evt_near_box")])
fn("box_click", [
    "data remove entity @s interaction",
    f"execute positioned {xyz(BOX)} if entity @e[tag=ln_enemy,distance=..6] run title @a actionbar {jtext({'text': '先清掉接線箱附近的敵人！', 'color': '#FF6050'})}",
    f"execute positioned {xyz(BOX)} unless entity @e[tag=ln_enemy,distance=..6] if score #rep ln matches 0 run scoreboard players set #rep ln 1",
])
bar = [{"text": "修理接線箱  ", "color": "#7FD8FF"}, {"score": {"name": "#rp", "objective": "ln"}, "color": "white"}, {"text": "%", "color": "white"}]
fn("repair", [
    "scoreboard players add #rep ln 1",
    "scoreboard players operation #rp ln = #rep ln", "scoreboard players set #k ln 100", "scoreboard players operation #rp ln *= #k ln",
    f"scoreboard players set #k ln {REP}", "scoreboard players operation #rp ln /= #k ln",
    f"title @a actionbar {jtext(bar)}",
    f"particle minecraft:electric_spark {BOX[0] + 0.5} {BOX[1] + 1} {BOX[2] + 0.5} 0.3 0.3 0.3 0.1 2 force @a",
    f"execute positioned {BOX[0] + 0.5} {BOX[1]} {BOX[2] + 0.5} unless entity {P.replace(']', ',distance=..3]')} run function {NS}/repair_stop",
    f"execute positioned {xyz(BOX)} if entity @e[tag=ln_enemy,distance=..6] run function {NS}/repair_stop",
    f"execute if score #rep ln matches {REP}.. run function {NS}/fixed",
])
fn("repair_stop", ["scoreboard players set #rep ln 0", f"title @a actionbar {jtext({'text': '修理中斷：站在接線箱旁邊、清掉附近的敵人', 'color': '#FF6050'})}"])
fn("fixed", [
    "scoreboard players set #rep ln 0", "scoreboard players set #fixed ln 1",
    "kill @e[tag=c2_boxbtn]", "kill @e[tag=c2_boxlbl]", "kill @e[tag=c2_sab]",
    f"particle minecraft:electric_spark {xyz(BOX)} 0.5 1 0.5 0.4 60 force @a",
    f"playsound minecraft:block.beacon.activate master @a {xyz(BOX)} 2 1.2",
    f"title @a actionbar {jtext({'text': '線路接通', 'color': '#7FD8FF'})}",
    f"schedule function {NS}/fixed_cut 30t replace",
])
fn("fixed_cut", [*goto(10), "lnhud cutscene @a ln:ch02_fixed"])
fn("s10", [f"function {NS}/embers"])
ROOF_POS = [(20.5, 115, 1264.5), (23.5, 115, 1264.5), (20.5, 115, 1268.5), (23.5, 115, 1268.5)]
ROOF_TP = [f"tp @a[gamemode=adventure,scores={{ln_pid={k + 1}}}] {xyz(p)} 13 -4" for k, p in enumerate(ROOF_POS)]
fn("pids", ["scoreboard objectives add ln_pid dummy", "scoreboard players reset @a ln_pid", f"tag {P} add c2_nopid",
            *[f"execute as @a[tag=c2_nopid,limit=1,sort=random] run function {NS}/pid_{k}" for k in range(1, 5)],
            "tag @a remove c2_nopid"])
for k in range(1, 5):
    fn(f"pid_{k}", [f"scoreboard players set @s ln_pid {k}", "tag @s remove c2_nopid"])
fn("to_roof", ROOF_TP + [f"execute as {P} unless score @s ln_pid matches 1.. run tp @s {xyz(ROOF_POS[0])} 13 -4",
                         "tp @e[tag=ln_baiya] 24.5 115 1266.5 13 0", "tp @e[tag=ln_tank] 22.5 111 1270.5 13 0", "tp @e[tag=ln_fox] 21.5 111 1265.5 180 0"])

# ---- 2 望遠鏡：回觀測站拿望遠鏡，標記三個能量源
CLUES = [("vent", A["vent"]), ("cable", A["cable"]), ("crack", A["crack"])]
ZONES = [(c[0] + dx, surf(c[0] + dx, c[2] + dz) + 14, c[2] + dz) for (_, c), (dx, dz) in zip(CLUES, [(9, -15), (-12, 9), (12, 15)])]


def eye_dist(p):
    return math.dist((SEAT[0], SEAT[1] + 1.6, SEAT[2]), p)


def scoped(target_tag, center, who="@a[tag=ln_scope]", R=6, flag="#hit", step=6):
    """視線（從眼睛往前 D 格）落在目標 R 格內 → flag = 1"""
    d0 = int(eye_dist(center))
    out = [f"scoreboard players set {flag} ln 0"]
    for D in range(max(20, d0 - 40), d0 + 41, step):
        out.append(f"execute if score {flag} ln matches 0 as {who} at @s anchored eyes positioned ^ ^ ^{D} "
                   f"if entity @e[tag={target_tag},distance=..{R}] run scoreboard players set {flag} ln 1")
    return out


fn("to_s2", [
    *goto(2),
    f"function {NS}/to_roof",
    "scoreboard players set #scope ln 1",
    # 快捷欄 1～5 是固定的（槍、手槍、刀、投擲、醫療），望遠鏡直接放第 6 格，不會掉進背包
    f"item replace entity {P} hotbar.5 with minecraft:spyglass",
    event("evt_scope"),
    *bossbar("目標：用望遠鏡標記三個能量源（西南邊雪山的北坡）"),
    "lnhud waypoint @a clear",
    *[label("c2_zone", (z[0] - 0.5, z[1], z[2] - 0.5), "◇ 能量反應", "#7FD8FF", scale=10, dy=0) for z in ZONES],
    *[f'summon marker {xyz(z)} {{Tags:["ln","c2_zone"]}}' for z in ZONES],
    *[f'summon marker {xyz(c)} {{Tags:["ln","c2_clue","c2_clue_{nm}"]}}' for nm, c in CLUES],
    *[f"scoreboard players set #mk_{nm} ln 0" for nm, _ in CLUES],
    "scoreboard players set #marks ln 0",
    "scoreboard players set #st ln 0",
])
s2 = [
    f"function {NS}/embers",
    f"function {NS}/clue_fx",
    "scoreboard players add #st ln 1",
    # 騷擾：每 30 秒 2 名
    "scoreboard players operation #tm ln = #st ln", "scoreboard players set #k ln 600", "scoreboard players operation #tm ln %= #k ln",
    "execute store result score #alive ln if entity @e[tag=ln_enemy]",
    "scoreboard players set #extra ln 0",
    f"execute if score #st ln matches 300.. if score #tm ln matches 300 positioned {xyz(SPAWN['south'])} run function {NS}/sq/south",
    "execute as @e[tag=c2_zone] at @s run particle minecraft:dust 0.4 0.8 1 3 ~ ~ ~ 4 3 4 0 2 force @a",
]
for ci_, (nm, c) in enumerate(CLUES):
    fn(f"scope_{nm}", [*scoped(f"c2_clue_{nm}", c, R=4.5, step=3),
                        f"execute if score #hit ln matches 1 run scoreboard players add #mk_{nm} ln 1",
                        *[f"execute if score #hit ln matches 1 if score #mk_{nm} ln matches {lo}..{hi} run title @a[tag=ln_scope] actionbar "
                          f"{jtext({'text': '鎖定中 ' + bar + ' 穩住……', 'color': '#7FD8FF'})}"
                          for lo, hi, bar in ((0, 9, '▮▯▯▯'), (10, 19, '▮▮▯▯'), (20, 29, '▮▮▮▯'), (30, 39, '▮▮▮▮'))],
                        f"execute if score #hit ln matches 0 run scoreboard players set #mk_{nm} ln 0",
                        f"execute if score #mk_{nm} ln matches 40.. run function {NS}/mark_{nm}"])
    s2 += [f"execute if score #scope ln matches 1 if score #mk_{nm} ln matches 0..39 if entity @a[tag=ln_scope] run function {NS}/scope_{nm}",
           f"execute if score #st ln matches {1000 + 300 * ci_} if score #mk_{nm} ln matches 0..39 run {event('evt_hint_' + nm)}",
           f"execute if score #st ln matches 1900 if score #mk_{nm} ln matches 0..39 run summon block_display {c[0]} {c[1] - 2} {c[2]} "
           f'{{Tags:["ln","c2_hintglow"],Glowing:1b,glow_color_override:16766720,view_range:12f,block_state:{{Name:"minecraft:glass"}},'
           "transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-1.5f,0f,-1.5f],scale:[3f,4f,3f]}}"]
    fn(f"mark_{nm}", [
        f"scoreboard players set #mk_{nm} ln 99",
        "scoreboard players add #marks ln 1",
        disp((c[0], c[1] - 3, c[2]), "light_blue_stained_glass", ["c2_pillar"], (-0.6, 0, -0.6), (1.2, 70, 1.2),
             extra="Glowing:1b,glow_color_override:6737151,", vr=16),
        f"particle minecraft:end_rod {xyz(c)} 0.5 4 0.5 0.05 60 force @a",
        "execute as @a at @s run playsound minecraft:block.beacon.power_select master @s ~ ~ ~ 1 1.4",
        f"title @a actionbar {jtext({'text': '已標記', 'color': '#7FD8FF'})}",
        f"execute if score #marks ln matches 1 run {event('evt_mark1')}",
        f"execute if score #marks ln matches 2 run {event('evt_mark2')}",
        f"execute if score #marks ln matches 3 run {event('evt_mark3')}",
        f"execute if score #marks ln matches 3 run schedule function {NS}/to_s3 60t replace",
    ])
fn("s2", s2)
# ---- 3 巨砲現身＋反擊失敗（過場 ch02_reveal 播鏡頭，這裡跑動畫；護盾那段從 SH0 開始）
SH0 = 512                                      # 艦隊反擊：SH0+20 發射飛彈、SH0+60～74 打在護盾上
# 時間表（tick，和過場 ch02_reveal 同步）：
#   10～100 第一段：山在震、雪崩、裂縫冒藍光     100 第二段：砲猛地衝出地面（50 tick）
#   150 第三段：頂到位（16 tick）                190 上鎖：重響、蒸汽、警示燈；196～226 燈條由後往前亮
#   240 瞄準鏡頭亮藍光                           400 充能、444 開火打沉先鋒艦雷霆號
#   166 砲管往前伸出來（24 tick）
R3_FAST, R3_LOCK, R3_EXT, R3_DONE, R3_LENS, R3_CHARGE, R3_FIRE = 100, 150, 166, 190, 240, 400, 444


def ring(r, ang):
    a = math.radians(ang)
    x, z = PIV[0] + r * math.cos(a), PIV[2] + r * math.sin(a)
    return (round(x, 1), surf(x, z), round(z, 1))


# 雪崩：往下坡的北邊、東邊（角度 0 = 東、-90 = 北）
AVAL = [ring(r, a) for r, a in ((15, -20), (22, -40), (18, -70), (26, -95), (14, 20), (24, 5), (30, -55))]
CRACKS = [ring(r, a) for r, a in ((11, -150), (13, 40), (10, -60), (12, 120), (9, 170))]
van_c = (VAN[0] + 0.5, 64, VAN[1] + 0.5)
MZ0 = muzzle(YAW0)
base = f"{PIV[0]} {GY + 1} {PIV[2]}"


def at(t, *cmds):
    lo, hi = (t, t) if isinstance(t, int) else t
    rng = f"{lo}" if lo == hi else f"{lo}..{hi}"
    return [f"execute if score #t ln matches {rng} run {c}" for c in cmds]


def hear(sound, vol, pitch):
    return f"execute as @a at @s run playsound {sound} master @s ~ ~ ~ {vol} {pitch}"


fn("to_s3", [
    *goto(3),
    "kill @e[tag=ln_enemy]", "kill @e[tag=c2_zone]", "kill @e[tag=c2_hintglow]", "kill @e[tag=c2_pillar]",
    "tag @a remove ln_scope",
    f"tp @e[tag=c2_beam] {LAMP[0]} 40 {LAMP[2]}", f"tp @e[tag=c2_spot] {LAMP[0]} 40 {LAMP[2]}",   # 探照燈光束先收起來（S4 才開燈）
    "lnhud cutscene @a ln:ch02_reveal",
    "lnhud music @a ch02_reveal 40",
])
crack_fx = []
for i, c in enumerate(CRACKS):
    t = 30 + i * 15
    crack_fx += at(t, disp((c[0], c[1] - 2, c[2]), "light_blue_stained_glass", [f"c2_crk{i}"], (-0.4, 0, -0.4), (0.8, 26, 0.8),
                           extra=LENS_GLOW, vr=16),
                   f"particle minecraft:electric_spark {c[0]} {c[1] + 1} {c[2]} 0.6 2 0.6 0.5 60 force @a",
                   f"particle minecraft:end_rod {c[0]} {c[1] + 2} {c[2]} 0.3 3 0.3 0.08 30 force @a",
                   f"particle minecraft:cloud {c[0]} {c[1] + 1} {c[2]} 1 0.5 1 0.08 20 force @a",
                   hear("minecraft:block.respawn_anchor.charge", 1.2, 0.5 + 0.08 * i))
    crack_fx += at(t + 14, f"kill @e[tag=c2_crk{i}]")
aval_fx = []
for p in AVAL:
    aval_fx += at((15, 110), f"particle minecraft:block snow_block {p[0]} {p[1] + 1.5} {p[2]} 4 1.5 4 0 30 force @a",
                  f"particle minecraft:cloud {p[0]} {p[1] + 1.5} {p[2]} 4 1.2 4 0.06 8 force @a",
                  f"particle minecraft:falling_dust snow_block {p[0]} {p[1] + 6} {p[2]} 5 3 5 0 10 force @a")
red_blink = []
for k in range(R3_DONE + 2, 960, 20):
    red_blink += at(k, f"function {NS}/gun_red") + at(k + 10, f"function {NS}/gun_red_off")
fn("s3", [
    # ---- 第一段：山在震、雪崩、裂縫冒藍光
    *at(10, hear("minecraft:entity.warden.emerge", 2, 0.5), hear("lnai:sfx.boom", 1.2, 0.4)),
    *at(55, hear("minecraft:entity.warden.emerge", 2, 0.4)),
    *aval_fx, *crack_fx,
    *at((15, 100), f"particle minecraft:block deepslate {base} 9 2 9 0 30 force @a"),
    # ---- 第二段：衝出地面
    *at(R3_FAST, f"function {NS}/gun_rise_fast", hear("lnai:sfx.boom", 2, 0.5), hear("minecraft:entity.ravager.roar", 2, 0.5),
        f"particle minecraft:explosion_emitter {base} 4 1 4 0 3 force @a"),
    *at(R3_FAST + 4, hear("minecraft:block.piston.extend", 2, 0.5)),
    *at((R3_FAST, R3_LOCK), f"particle minecraft:block deepslate {base} 10 3 10 0 80 force @a",
        f"particle minecraft:block snow_block {base} 10 4 10 0 60 force @a",
        f"particle minecraft:large_smoke {base} 9 3 9 0.06 25 force @a",
        f"particle minecraft:cloud {base} 10 3 10 0.12 12 force @a"),
    # ---- 第三段：頂到位、上鎖
    *at(R3_LOCK, f"function {NS}/gun_rise_lock", hear("minecraft:block.piston.extend", 2, 0.35)),
    *at(R3_EXT, f"function {NS}/gun_extend", hear("minecraft:block.piston.extend", 2, 0.5), hear("minecraft:entity.iron_golem.repair", 2, 0.5)),
    *at((R3_EXT, R3_DONE), f"particle minecraft:electric_spark {MZ0[0]:.1f} {MZ0[1]:.1f} {MZ0[2]:.1f} 6 2 6 0.3 4 force @a"),
    *at((R3_LOCK, R3_DONE), f"particle minecraft:block deepslate {base} 9 1 9 0 25 force @a"),
    *at(R3_DONE, hear("minecraft:block.anvil.land", 2, 0.5), hear("minecraft:block.iron_door.close", 2, 0.5), hear("lnai:sfx.boom", 1.6, 0.6),
        f"particle minecraft:explosion {base} 8 0.5 8 0 12 force @a"),
    *at((R3_DONE, R3_DONE + 50), f"particle minecraft:cloud {PIV[0]} {GY + 4} {PIV[2]} 9 1.5 9 0.15 18 force @a",
        f"particle minecraft:campfire_cosy_smoke {PIV[0]} {GY + 6} {PIV[2]} 8 1 8 0.03 3 force @a"),
    *at(R3_DONE + 2, hear("minecraft:block.fire.extinguish", 2, 0.5)),
    *red_blink,
    *[c for i in range(1, 8) for c in at(R3_DONE + 6 + (i - 1) * 5, f"function {NS}/gun_strip{i}",
                                         hear("minecraft:block.beacon.power_select", 1.2, 0.5 + 0.12 * i))],
    # ---- 瞄準鏡頭亮起
    *at(R3_LENS, f"function {NS}/gun_lens_on", hear("minecraft:block.beacon.activate", 2, 0.5)),
    *at((R3_LENS, R3_LENS + 30), f"execute as @e[tag=c2_lens] at @s run particle minecraft:electric_spark ~ ~ ~ 3 3 3 0.4 12 force @a"),
    # ---- 第一發：打沉先鋒艦
    *at(R3_CHARGE, 'execute as @e[tag=c2_glow] run data merge entity @s {block_state:{Name:"minecraft:sea_lantern"}}',
        hear("minecraft:entity.warden.sonic_charge", 2, 0.6)),
    *at((R3_CHARGE, R3_FIRE), f"particle minecraft:electric_spark {MZ0[0]:.1f} {MZ0[1]:.1f} {MZ0[2]:.1f} 2 2 2 0.4 12 force @a"),
    *at(R3_FIRE, f"particle minecraft:flash {MZ0[0]:.1f} {MZ0[1]:.1f} {MZ0[2]:.1f} 0 0 0 0 1 force @a",
        f"particle minecraft:explosion {MZ0[0]:.1f} {MZ0[1]:.1f} {MZ0[2]:.1f} 1 1 1 0 4 force @a",
        hear("minecraft:entity.warden.sonic_boom", 2, 0.6), "lnhud tint @a 60C0E0FF 10 flash",
        *line(MZ0, van_c, 5, "minecraft:end_rod", "0.1 0.1 0.1 0 2"), *shot_beam(MZ0, van_c),
        *boom(van_c, vol=14), f"particle minecraft:flash {xyz(van_c)} 0 0 0 0 1 force @a",
        "scoreboard players set #sk5 ln 1"),
    *at(R3_FIRE + 12, "kill @e[tag=c2_shot]"),
    # 雷霆號：連環爆炸、大火、黑煙柱（過場在海面上拍它）
    *at((R3_FIRE, R3_FIRE + 220), f"particle minecraft:flame {van_c[0]} 66 {van_c[2]} 2 2 7 0.03 25 force @a",
        f"particle minecraft:lava {van_c[0]} 66 {van_c[2]} 2 1 6 0 2 force @a",
        f"particle minecraft:campfire_signal_smoke {van_c[0]} 68 {van_c[2]} 1.5 1 5 0.02 3 force @a"),
    *[c for dt in (26, 52, 75) for c in at(R3_FIRE + dt, *boom((van_c[0], 66, van_c[2] + (dt % 3 - 1) * 6), vol=10))],
    *at(R3_FIRE + 6, 'execute as @e[tag=c2_glow] run data merge entity @s {block_state:{Name:"minecraft:light_blue_stained_glass"}}'),
    # ---- 艦隊反擊 → 護盾
    f"execute if score #t ln matches {SH0}..{SH0 + 100} run function {NS}/shield",
    f"execute if score #t ln matches {SH0 + 100} run kill @e[tag=c2_shield]",
    f"function {NS}/lens_follow",
])

# ---- 4 葬禮：三次充能，探照燈照瞎瞄準器
CHARGE = [12 * TPS, 9 * TPS, 7 * TPS]
GAP = 35 * TPS
WAIT = 20 * TPS
PRACTICE = 5 * TPS                             # 第一次坐上探照燈後，先給 5 秒找瞄準鏡頭再開始充能
BLIND = 3 * TPS
END_SHIELD = 20 * TPS
fn("to_s4", [
    *goto(4),
    "scoreboard players set #ph ln 1",       # 1 等人上燈、2 充能、3 間隔（護盾在過場裡演完了）
    "scoreboard players set #ci ln 0",       # 第幾次充能（1～3）
    "scoreboard players set #lit ln 0",      # 燈亮過了（第一波敵人出發）
    "scoreboard players set #lvl ln 0",
    "scoreboard players set #extra ln 0",
    "scoreboard players set #pt ln 0",
    f"function {NS}/set_max",
    "bossbar set ln:obj visible true",
    *bossbar("目標：用屋頂的探照燈照瞎巨砲的瞄準器", "blue"),
    f"lnhud waypoint @a {xyz(SEAT)}",
    button("c2_seatbtn", SEAT, 1.2, 2.0),
    label("c2_seatlbl", (SEAT[0] - 0.5, SEAT[1], SEAT[2] - 0.5), "探照燈（右鍵操作）", "#F0E0A0", dy=2.4),
    "lnhud music @a ch02_funeral 40",
    f"function {NS}/to_roof",
    f"function {NS}/gun_red",
])
end_f = dialogue("funeral")
# 反擊失敗：飛彈從各艦飛向巨砲，在護盾上炸開
shield = []
for k, (x, z, _) in enumerate(SHIPS):
    src = (x + 0.5, 70, z + 0.5)
    # 飛彈本體：發光的長條，用 transformation 補間飛到護盾前（直線，和尾焰粒子同一條線）
    myaw = yaw_to(src, SHIELD_P)
    mpitch = -math.degrees(math.atan2(SHIELD_P[1] - src[1], math.hypot(SHIELD_P[0] - src[0], SHIELD_P[2] - src[2])))
    md = math.dist(src, SHIELD_P)
    shield.append(f"execute if score #t ln matches {SH0 + 20} run " + disp(src, "white_concrete", ["c2_msl", f"c2_msl{k}"], (-0.5, -0.5, 0), (1, 1, 4),
                  rot=(myaw, mpitch), extra="Glowing:1b,glow_color_override:16744448,", vr=16))
    shield.append(f"execute if score #t ln matches {SH0 + 21} run data merge entity @e[tag=c2_msl{k},limit=1] {{start_interpolation:0,interpolation_duration:{38 + k * 3},"
                  f"transformation:{{translation:[-0.5f,-0.5f,{md - 4:.1f}f]}}}}")
    for i in range(20):
        f = i / 20
        p = tuple(src[j] + (SHIELD_P[j] - src[j]) * f for j in range(3))
        shield.append(f"execute if score #t ln matches {SH0 + 20 + i * 2} run particle minecraft:firework {p[0]:.1f} {p[1]:.1f} {p[2]:.1f} 0.2 0.2 0.2 0.02 6 force @a")
        shield.append(f"execute if score #t ln matches {SH0 + 20 + i * 2} run particle minecraft:large_smoke {p[0]:.1f} {p[1]:.1f} {p[2]:.1f} 0.2 0.2 0.2 0.01 3 force @a")
    shield.append(f"execute if score #t ln matches {SH0 + 20} run playsound minecraft:entity.firework_rocket.launch master @a {xyz(src)} 12 0.5")
    shield.append(f"execute if score #t ln matches {SH0 + 20} run particle minecraft:large_smoke {xyz(src)} 1 1 1 0.05 30 force @a")
for i, t in enumerate(SH0 + d for d in (60, 64, 69, 74)):
    shield.append(f"execute if score #t ln matches {t} run kill @e[tag=c2_msl{i}]")
for i, t in enumerate(SH0 + d for d in (60, 64, 69, 74)):
    off = ((i - 1.5) * 5, (i % 2) * 4 - 2, (i - 1.5) * 4)
    p = tuple(SHIELD_P[j] + off[j] for j in range(3))
    shield += [f"execute if score #t ln matches {t} run {c}" for c in boom(p, vol=14)]
    shield.append(f"execute if score #t ln matches {t} run " + disp(SHIELD_P, "light_blue_stained_glass", ["c2_shield"], (-16, -12, 0), (32, 26, 0.5),
                                                                       rot=(YAW0, 0), extra="Glowing:1b,glow_color_override:6737151,", vr=16))
    shield.append(f"execute if score #t ln matches {t + 10} run kill @e[tag=c2_shield,limit=1,sort=arbitrary]")
fn("shield", shield)

# 充能：砲管轉向這次的目標船，鏡頭跟著移動；燈照在鏡頭上累計 3 秒 → 打偏
prev = YAW0
for ci in range(1, 4):
    tgt = SHIP_YAW[ci - 1]
    d = (tgt - prev) / CHARGE[ci - 1]
    prev = tgt
    sx, sz, name = SHIPS[ci - 1]
    ship_c = (sx + 0.5, 64, sz + 0.5)
    mz = muzzle(tgt)
    miss = (sx - 9.5, 62, sz + 4.5)
    bar_c = [{"text": f"巨砲充能中　目標：{name}　", "color": "#7FD8FF"}]
    fn(f"charge{ci}_go", [
        "scoreboard players set #ph ln 2", f"scoreboard players set #ci ln {ci}", "scoreboard players set #pt ln 0",
        "scoreboard players set #bl ln 0", "scoreboard players set #blinded ln 0",
        f"bossbar set ln:obj max {CHARGE[ci - 1]}", f"bossbar set ln:obj value 0",
        f"bossbar set ln:obj name {jtext(bar_c)}", "bossbar set ln:obj color blue",
        "execute as @a at @s run playsound minecraft:entity.warden.sonic_charge master @s ~ ~ ~ 1.5 0.5",
        "lnhud tint @a 5060A0FF 30 flash",
        *([event("evt_charge1")] if ci == 1 else []),
        f"lnhud waypoint @a {PIV[0]} {GY + LENS_H} {PIV[2]}",
        *([f"function {NS}/sniper"] if ci > 1 else []),   # 狙擊手第一發之後才出現；被打掉了 → 每次充能重新上一個
        "scoreboard players set #sn ln -20",
        f"execute unless entity @a[tag=c2_op] run {event('evt_nolight')}",
        "execute as @e[tag=c2_glow] run data merge entity @s {block_state:{Name:\"minecraft:sea_lantern\"}}",
        f"function {NS}/gun_lens_on",          # 上一發被照瞎的鏡頭修好了
    ])
    fn(f"charge{ci}", [
        "scoreboard players add #pt ln 1",
        "execute store result bossbar ln:obj value run scoreboard players get #pt ln",
        f"execute as @e[tag=c2_gun] at @s run tp @s ~ ~ ~ ~{d:.3f} ~",
        f"function {NS}/lens_follow",
        f"particle minecraft:electric_spark {mz[0]:.1f} {mz[1]:.1f} {mz[2]:.1f} 1.5 1.5 1.5 0.3 6 force @a",
        "scoreboard players operation #tm ln = #pt ln", "scoreboard players set #k ln 20", "scoreboard players operation #tm ln %= #k ln",
        f"execute if score #tm ln matches 0 as @a at @s run playsound minecraft:block.beacon.ambient master @s ~ ~ ~ 2 {0.5 + 0.4 * ci / 3:.2f}",
        f"execute if score #blinded ln matches 0 if entity @a[tag=c2_op] run function {NS}/beam_check",
        *([f"execute if entity @a[tag=c2_op] if entity @e[tag=c2_sniper] run function {NS}/laser"] if ci > 1 else []),
        f"execute as @e[tag=c2_lens] at @s run particle minecraft:dust 0.3 0.8 1 4 ~ ~ ~ 1.2 1.2 1.2 0 6 force @a",   # 瞄準鏡頭發亮
        "execute unless entity @a[tag=c2_op] run scoreboard players set #sn ln -20",
        f"execute if score #pt ln matches {CHARGE[ci - 1]}.. run function {NS}/fire{ci}",
    ])
    hit_line = line(mz, ship_c, 5, "minecraft:end_rod", "0.1 0.1 0.1 0 2")
    miss_line = line(mz, miss, 5, "minecraft:end_rod", "0.1 0.1 0.1 0 2")
    fn(f"fire{ci}", [
        "scoreboard players set #ph ln 3", "scoreboard players set #pt ln 0",
        f"lnhud waypoint @a {xyz(SEAT)}",
        "execute as @e[tag=c2_glow] run data merge entity @s {block_state:{Name:\"minecraft:light_blue_stained_glass\"}}",
        f"particle minecraft:flash {mz[0]:.1f} {mz[1]:.1f} {mz[2]:.1f} 0 0 0 0 1 force @a",
        "execute as @a at @s run playsound minecraft:entity.warden.sonic_boom master @s ~ ~ ~ 2 0.6",
        "lnhud tint @a 60C0E0FF 10 flash",
        f"execute if score #blinded ln matches 1 run function {NS}/miss{ci}",
        f"execute if score #blinded ln matches 0 run function {NS}/hit{ci}",
        "scoreboard players add #lvl ln 1",
        f"execute if score #lvl ln matches 1 run schedule function {NS}/after1 60t replace",
        f"execute if score #lvl ln matches 2 run schedule function {NS}/after2 60t replace",
        f"bossbar set ln:obj max {GAP}",
        *bossbar("目標：守住屋頂的探照燈，等它下一次充能", "blue"),
    ])
    fn(f"miss{ci}", hit_line[:0] + miss_line + [*shot_beam(mz, miss), f"schedule function {NS}/beam_off 8t replace",
        f"particle minecraft:cloud {miss[0]} 66 {miss[2]} 1.5 6 1.5 0.05 160 force @a",
        f"particle minecraft:splash {miss[0]} 64 {miss[2]} 3 3 3 0 600 force @a",
        f"particle minecraft:explosion {miss[0]} 63 {miss[2]} 2 1 2 0 4 force @a",
        f"playsound minecraft:entity.generic.splash master @a {xyz(miss)} 14 0.5",
        f"playsound lnai:sfx.boom master @a {xyz(miss)} 10 0.7",
        "scoreboard players add #esc ln 1",
        f"scoreboard players set #ek{ci} ln 1",
        event("evt_blind1") if ci == 1 else f"execute if score #esc ln matches 1 run {event('evt_blind1')}",
        *([] if ci == 1 else [f"execute if score #esc ln matches 2.. run {event('evt_blind')}"]),
    ])
    fn(f"hit{ci}", hit_line + [*shot_beam(mz, ship_c), f"schedule function {NS}/beam_off 8t replace",
        *boom(ship_c, vol=14),
        f"particle minecraft:flash {xyz(ship_c)} 0 0 0 0 1 force @a",
        f"scoreboard players set #sk{ci} ln 1",
        event(f"evt_hit{ci}"),
    ])
fn("after1", [event("evt_after1"), f"function {NS}/sniper"])
fn("after2", [event("evt_after2")])
# 狙擊手：紅點穩穩照在燈座上 3 秒（嗶聲越來越快）就開一槍，把人打下燈座。只有這一槍會把人打下來。
SN_AIM = 60
fn("laser", [
    "scoreboard players add #sn ln 1",
    *[f"execute if score #sn ln matches 0.. as @e[tag=c2_sniper] at @s anchored eyes facing entity @a[tag=c2_op,limit=1] eyes run particle minecraft:dust 1 0.1 0.1 0.7 ^ ^ ^{k} 0 0 0 0 1 force @a"
      for k in range(2, 44, 2)],
    "execute if score #sn ln matches 0.. as @a[tag=c2_op] at @s anchored eyes run particle minecraft:dust 1 0 0 1.5 ^ ^ ^0.6 0 0 0 0 1 force @s",
    *[f"execute if score #sn ln matches {t} as @a[tag=c2_op] at @s run playsound minecraft:block.note_block.bit master @a ~ ~ ~ 1.5 {1.2 + t / 100:.2f}"
      for t in (0, 20, 35, 45, 52, 57)],
    f"execute if score #sn ln matches 0.. as @a[tag=c2_op] run title @s actionbar {jtext({'text': '狙擊手的紅點在你身上！', 'color': '#FF6060'})}",
    f"execute if score #sn ln matches {SN_AIM}.. run function {NS}/sniper_shot",
])
fn("sniper_shot", [
    "scoreboard players set #sn ln -40",
    "execute as @e[tag=c2_sniper] at @s run playsound minecraft:entity.firework_rocket.blast master @a ~ ~ ~ 4 0.5",
    *[f"execute as @e[tag=c2_sniper] at @s anchored eyes facing entity @a[tag=c2_op,limit=1] eyes run particle minecraft:crit ^ ^ ^{k} 0 0 0 0 1 force @a"
      for k in range(2, 44, 3)],
    "execute as @a[tag=c2_op] run damage @s 4 minecraft:arrow",
    f"execute as @a[tag=c2_op] run function {NS}/seat_off",
])
fn("sniper", [f"execute unless entity @e[tag=c2_sniper] run " + enemy(A["sniper"], "red_sniper", 0, A["sniper"], hunt=96, tag="c2_sniper", wpr=1),
              "execute as @e[tag=c2_sniper,tag=ln_new] run data merge entity @s {NoAI:1b}",
              "team join ln_red @e[tag=ln_new]", "effect give @e[tag=ln_new] glowing infinite 0 true", "tag @e[tag=ln_new] remove ln_new", DRESS_LATER])
fn("beam_check", [
    *scoped("c2_lens", (PIV[0], GY + LENS_H, PIV[2]), who="@a[tag=c2_op]", R=10, flag="#bh"),
    "execute if score #bh ln matches 1 run scoreboard players add #bl ln 1",
    f"execute if score #bh ln matches 0 as @a[tag=c2_op] run title @s actionbar {jtext({'text': '把光束移到巨砲砲管上方、發藍光的瞄準鏡頭', 'color': '#F0E0A0'})}",
    *[f"execute if score #bh ln matches 1 if score #bl ln matches {lo}..{hi} as @a[tag=c2_op] run title @s actionbar "
      f"{jtext({'text': '照到瞄準鏡頭了！' + bar + ' 穩住……', 'color': '#FFF0A0'})}"
      for lo, hi, bar in ((0, 14, '▮▯▯▯'), (15, 29, '▮▮▯▯'), (30, 44, '▮▮▮▯'), (45, BLIND, '▮▮▮▮'))],
    f"execute if score #bh ln matches 1 as @e[tag=c2_lens] at @s run particle minecraft:end_rod ~ ~ ~ 1 1 1 0.05 3 force @a",
    f"execute if score #bl ln matches {BLIND}.. run function {NS}/blinded",
])
fn("blinded", [
    "scoreboard players set #blinded ln 1",
    "execute as @e[tag=c2_lens] at @s run particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force @a",
    "execute as @e[tag=c2_lens] at @s run particle minecraft:large_smoke ~ ~ ~ 1 1 1 0.05 40 force @a",
    "execute as @e[tag=c2_lensface] run data merge entity @s {block_state:{Name:\"minecraft:white_stained_glass\"}}",
    "execute as @a at @s run playsound minecraft:block.glass.break master @s ~ ~ ~ 1 0.6",
    f"title @a actionbar {jtext({'text': '瞄準器被照瞎了！', 'color': '#FFF0A0'})}",
])
# 燈亮 → 第一波；每個間隔的開頭和中段派兵（充能期間不派）
s4 = [
    f"function {NS}/dlg/funeral",
    f"function {NS}/embers",
    f"function {NS}/light",
    f"execute if score #ph ln matches 1 run scoreboard players add #pt ln 1",
    f"execute if score #ph ln matches 1 if score #pt ln matches {WAIT}.. run function {NS}/charge1_go",
    *[f"execute if score #ph ln matches 2 if score #ci ln matches {ci} run function {NS}/charge{ci}" for ci in (1, 2, 3)],
    "execute if score #ph ln matches 3 run function " + NS + "/gap",
    f"execute if score #lit ln matches 0 if entity @a[tag=c2_op] run function {NS}/first_light",
]
fn("s4", s4)
fn("first_light", ["scoreboard players set #lit ln 1", f"function {NS}/wave",
                   f"lnhud waypoint @a {PIV[0]} {GY + LENS_H} {PIV[2]}",
                   f"execute if score #pt ln matches ..{WAIT - PRACTICE - 1} run scoreboard players set #pt ln {WAIT - PRACTICE}",
])
fn("wave", [
    "execute store result score #alive ln if entity @e[tag=ln_enemy]",
    "scoreboard players operation #extra ln = #esc ln",
    f"execute positioned {xyz(SPAWN['south'])} run function {NS}/sq/south",
    f"execute if score #lvl ln matches 1.. positioned {xyz(SPAWN['cliff'])} run function {NS}/sq/cliff",
])
fn("gap", [
    "scoreboard players add #pt ln 1",
    "execute store result bossbar ln:obj value run scoreboard players get #pt ln",
    f"execute if score #pt ln matches 20 run function {NS}/wave",
    f"execute if score #pt ln matches {GAP // 2} run function {NS}/wave",
    f"execute if score #ci ln matches 1 if score #pt ln matches {GAP}.. run function {NS}/charge2_go",
    f"execute if score #ci ln matches 2 if score #pt ln matches {GAP}.. run function {NS}/charge3_go",
    f"execute if score #ci ln matches 3 if score #pt ln matches 300.. run function {NS}/to_s5",
])

# 探照燈操作
fn("light", [
    f"execute as @e[tag=c2_seatbtn] if data entity @s interaction run function {NS}/seat_click",
    f"execute as @a[tag=c2_op] run tp @s {SEAT[0]} {SEAT[1]} {SEAT[2]}",
    # 有人操作時：玻璃光束收起來（從後面順著看會整片擋住畫面），改成從燈頭射出的光點線＋落點的光圈
    f"execute if entity @a[tag=c2_op] run tp @e[tag=c2_beam] {LAMP[0]} 40 {LAMP[2]}",
    *[f"execute as @a[tag=c2_op] at @s anchored eyes positioned ^ ^-1 ^0.8 run particle minecraft:dust 1 0.97 0.8 {1.0 if k < 60 else 3.0} ^ ^ ^{k} 0 0 0 0 1 force @a"
      for k in [*range(2, 60, 4), *range(60, 200, 8)]],
    f"execute as @a[tag=c2_op] at @s anchored eyes run tp @e[tag=c2_spot] ^ ^ ^{SPOT_D} ~ ~",
    f"execute unless entity @a[tag=c2_op] run tp @e[tag=c2_spot] {LAMP[0]} 40 {LAMP[2]}",
    f"execute as @a[tag=c2_op,scores={{ln_snk=1..}}] run function {NS}/seat_off",
    f"execute if score #ph ln matches 1 as @a[tag=c2_op] run title @s actionbar {jtext({'text': '先找到巨砲：導航點那裡、砲管上方發藍光的鏡頭。充能開始後照住它 3 秒（蹲下離開）', 'color': '#F0E0A0'})}",
    f"execute if score #ph ln matches 2 if score #blinded ln matches 1 as @a[tag=c2_op] run title @s actionbar {jtext({'text': '瞄準鏡頭照瞎了！這一發會打偏', 'color': '#A0FFA0'})}",
    f"execute if score #ph ln matches 3 as @a[tag=c2_op] run title @s actionbar {jtext({'text': '巨砲冷卻中：可以先下去清敵人、打狙擊手，上方進度條滿了會再充能', 'color': '#F0E0A0'})}",
    "scoreboard players set @a ln_snk 0",
    "scoreboard players set @a ln_dmg 0",
    f"execute unless entity @a[tag=c2_op] as @e[tag=c2_beam] run tp @s {xyz(LAMP)} 200 -25",
])
fn("seat_click", [
    "execute unless entity @a[tag=c2_op] on target run tag @s add c2_op",
    "data remove entity @s interaction",
    "effect give @a[tag=c2_op] slowness infinite 6 true",
    "scoreboard players set @a ln_snk 0",
    "kill @e[tag=c2_seatlbl]",
    "execute as @a[tag=c2_op] at @s run playsound minecraft:block.lever.click master @a ~ ~ ~ 1 0.6",
])
fn("seat_off", [
    "tag @s remove c2_op", "effect clear @s slowness",
    f"tp @s {SEAT[0] + 1.2} {SEAT[1]} {SEAT[2]}",
    label("c2_seatlbl", (SEAT[0] - 0.5, SEAT[1], SEAT[2] - 0.5), "探照燈（右鍵操作）", "#F0E0A0", dy=2.4),
])

# ---- 5 連射（過場 ch02_barrage）
fn("to_s5", [
    *goto(5),
    "kill @e[tag=ln_enemy]",
    "execute as @a[tag=c2_op] run function " + NS + "/seat_off",
    "kill @e[tag=c2_seatbtn]", "kill @e[tag=c2_seatlbl]",
    "bossbar set ln:obj visible false",
    "lnhud waypoint @a clear",
    "lnhud cutscene @a ln:ch02_barrage",
    "lnhud music @a ch05_after 40",
    f"execute as @e[tag=c2_pivot] at @s run " + disp(("~", "~", "~"), "iron_block", ["c2_gun", "c2_shutter"], (-3.3, LENS_H - 3.1, 1.3), (6.6, 6.2, 0.6), rot=(SHIP_YAW[2], 0), br=6, vr=12),
])
s5 = [f"function {NS}/embers", f"function {NS}/lens_follow"]
for i in range(3):
    t = 60 + i * 50
    sx, sz, _ = SHIPS[i]
    ship_c = (sx + 0.5, 64, sz + 0.5)
    mz = muzzle(SHIP_YAW[i])
    fire = [f"execute as @e[tag=c2_gun] at @s run tp @s ~ ~ ~ {SHIP_YAW[i]:.1f} 0", *line(mz, ship_c, 6, "minecraft:end_rod", "0.1 0.1 0.1 0 2"),
            *shot_beam(mz, ship_c), f"schedule function {NS}/beam_off 8t replace",
            *boom(ship_c, vol=14), f"particle minecraft:flash {mz[0]:.1f} {mz[1]:.1f} {mz[2]:.1f} 0 0 0 0 1 force @a",
            "execute as @a at @s run playsound minecraft:entity.warden.sonic_boom master @s ~ ~ ~ 2 0.7", f"scoreboard players set #sk{i + 1} ln 1"]
    fn(f"barrage{i + 1}", fire)
    s5.append(f"execute if score #t ln matches {t} if score #sk{i + 1} ln matches 0 run function {NS}/barrage{i + 1}")
sx, sz, _ = SHIPS[3]
ship_c = (sx + 0.5, 64, sz + 0.5)
mz = muzzle(SHIP_YAW[3])
fn("beam_off", ["kill @e[tag=c2_shot]"])
fn("barrage4", [f"execute as @e[tag=c2_gun] at @s run tp @s ~ ~ ~ {SHIP_YAW[3]:.1f} 0", *line(mz, ship_c, 6, "minecraft:end_rod", "0.1 0.1 0.1 0 2"),
                *shot_beam(mz, ship_c), f"schedule function {NS}/beam_off 8t replace",
                *boom(ship_c, vol=16), f"particle minecraft:flash {mz[0]:.1f} {mz[1]:.1f} {mz[2]:.1f} 0 0 0 0 1 force @a",
                "execute as @a at @s run playsound minecraft:entity.warden.sonic_boom master @s ~ ~ ~ 2 0.5", "scoreboard players set #sk4 ln 1",
                "lnhud tint @a 50FFFFFF 20 flash"])
s5.append(f"execute if score #t ln matches 300 run function {NS}/barrage4")
for t, (mx, mz2) in zip((35, 88, 135, 200, 245, 275), ((160, 1325), (182, 1372), (158, 1388), (170, 1430), (186, 1440), (166, 1468))):
    p = (mx + 0.5, 62, mz2 + 0.5)
    fn(f"blind{t}", [f"particle minecraft:cloud {p[0]} 66 {p[2]} 1.5 6 1.5 0.05 140 force @a", f"particle minecraft:splash {p[0]} 64 {p[2]} 3 3 3 0 500 force @a",
                     f"playsound minecraft:entity.generic.splash master @a {xyz(p)} 14 0.5", f"playsound lnai:sfx.boom master @a {xyz(p)} 10 0.7",
                     f"particle minecraft:flash {muzzle(YAW0)[0]:.1f} {muzzle(YAW0)[1]:.1f} {muzzle(YAW0)[2]:.1f} 0 0 0 0 1 force @a"])
    s5.append(f"execute if score #t ln matches {t} run function {NS}/blind{t}")
fn("s5", s5)

# ---- 6 砲擊：瞄準光沿崖道追，每 4 秒開火炸掉一段路
ROUTE = [[SEAT[0], SEAT[1], SEAT[2]]] + A["route"]          # 瞄準光從屋頂的探照燈開始
CPS = A["checkpoints"]
CP_IDX = []
for cp in CPS:
    CP_IDX.append(min(range(len(ROUTE)), key=lambda i: math.dist(ROUTE[i], cp)))
SPEED = 0.17
nodes = [f'summon marker {r[0]} {r[1] + 0.2} {r[2]} {{Tags:["ln","c2_node","c2_n{i}"]}}' for i, r in enumerate(ROUTE)]
fn("nodes", ["kill @e[tag=c2_node]", *nodes])
fn("to_s6", [
    *goto(6),
    "kill @e[tag=c2_shutter]",
    f"execute as @e[tag=c2_gun] at @s run tp @s ~ ~ ~ {YAW_OP:.1f} 0",
    f"function {NS}/lens_follow",
    f"function {NS}/nodes",
    "scoreboard players set #seg ln 0",
    "scoreboard players set #fox ln 0",
    "scoreboard players set #ai ln 0",
    "scoreboard players set #hold ln 0",
    "scoreboard players set @a ln_cp 0",
    f"tp {P} 23.5 111 1266.5 -90 0",
    "tp @e[tag=ln_baiya] 23.5 111 1265.3 -90 0", "tp @e[tag=ln_tank] 22.5 111 1267.5 -90 0", "tp @e[tag=ln_fox] 22.5 111 1265.5 -90 0",
    f'summon marker {ROUTE[0][0]} {ROUTE[0][1]} {ROUTE[0][2]} {{Tags:["ln","c2_aim"]}}',
    "bossbar set ln:obj visible false",
    f"lnhud waypoint @a {xyz(A['cave_mouth'])}",
    "lnhud music @a ch02_escape 30",
])
dialogue("s6")
MUZ_OP = muzzle(YAW_OP)
fn("aim_beam", [
    *[f"execute positioned {MUZ_OP[0]:.1f} {MUZ_OP[1]:.1f} {MUZ_OP[2]:.1f} facing entity @e[tag=c2_aim,limit=1] feet run particle minecraft:dust 0.3 0.7 1 1.8 ^ ^ ^{k} 0 0 0 0 1 force @a"
      for k in range(0, 260, 8)],
    "execute as @e[tag=c2_aim] at @s run particle minecraft:dust 0.3 0.8 1 2.5 ~ ~0.2 ~ 1.2 0.1 1.2 0 12 force @a",
    "execute as @e[tag=c2_aim] at @s run particle minecraft:end_rod ~ ~0.5 ~ 0.3 0.3 0.3 0.02 2 force @a",
])
fn("aim_move", [
    "execute as @e[tag=c2_node] if score @s ln_age = #ai ln run tag @s add c2_next",
    f"execute if score #fox ln matches 1 as @e[tag=c2_aim] at @s facing entity @e[tag=c2_next,limit=1] feet run tp @s ^ ^ ^{SPEED / 2:.3f}",
    f"execute unless score #fox ln matches 1 as @e[tag=c2_aim] at @s facing entity @e[tag=c2_next,limit=1] feet run tp @s ^ ^ ^{SPEED:.3f}",
    "execute as @e[tag=c2_aim] at @s if entity @e[tag=c2_next,distance=..0.3] run scoreboard players add #ai ln 1",
    "tag @e[tag=c2_next] remove c2_next",
])
fn("nodes_score", [f"scoreboard players set @e[tag=c2_n{i}] ln_age {i}" for i in range(len(ROUTE))])
files["nodes"] = files["nodes"].rstrip("\n") + f"\nfunction {NS}/nodes_score\n"
MAT = A["path_mat"]
fn("aim_fire", [
    "execute as @e[tag=c2_aim] at @s run particle minecraft:explosion_emitter ~ ~1 ~ 0.5 0.5 0.5 0 1 force @a",
    "execute as @e[tag=c2_aim] at @s run particle minecraft:block cobbled_deepslate ~ ~ ~ 2 1 2 0 80 force @a",
    "execute as @e[tag=c2_aim] at @s run playsound lnai:sfx.boom master @a ~ ~ ~ 6 0.6",
    "execute as @e[tag=c2_aim] at @s run playsound minecraft:entity.warden.sonic_boom master @a ~ ~ ~ 3 1.2",
    *[f"execute as @e[tag=c2_aim] at @s run fill ~-1 ~-2 ~-1 ~1 ~1 ~1 air replace minecraft:{m}" for m in MAT],
    "execute as @e[tag=c2_aim] at @s if block ~ ~-1 ~ air run setblock ~ ~-1 ~ cobbled_deepslate",   # 踏腳石
    "execute as @e[tag=c2_aim] at @s as @a[gamemode=adventure,distance=..3] run function " + NS + "/beam_hit",
    "execute as @a at @s run lnhud tint @s 30A0D0FF 8 flash",
])
# 被瞄準光打中、或掉下崖道（落水）→ 退回「自己」最近通過的檢查點（不倒地），崖道重蓋，
# 光點退到那個檢查點後面 4 個路點、停 3 秒，讓他重跑一小段
back = [f"execute if score @s ln_cp matches {i} run tp @s {xyz(CPS[i])}" for i in range(3)]
back_fx = [
    "effect give @s blindness 2 0 true", "effect give @s slowness 2 1 true",
    f"title @s actionbar {jtext({'text': '被打中了！退回檢查點', 'color': '#FF8080'})}",
    "execute positioned 0 0 0 run function ln:build/ch02_path",
    f"execute if score #fox ln matches 1 run {'fill 42 86 1274 43 90 1274'} barrier replace air",
    *[f"execute if score @s ln_cp matches {i} if score #ai ln matches {max(0, CP_IDX[i] - 4) + 1}.. run function {NS}/aim_back{i}" for i in range(3)],
    "scoreboard players set #hold ln 60",
]
for i in range(3):
    fn(f"aim_back{i}", [f"scoreboard players set #ai ln {max(0, CP_IDX[i] - 4)}", f"tp @e[tag=c2_aim] {xyz(ROUTE[max(0, CP_IDX[i] - 4)])}"])
fn("beam_hit", back + ["damage @s 4 minecraft:explosion"] + back_fx)
fn("fell", back + back_fx)
CAVE_SEL = "x=31,y=62,z=1256,dx=13,dy=10,dz=13"
fn("s6", [
    f"function {NS}/dlg/s6",
    f"function {NS}/lens_follow",
    "execute if score #hold ln matches 1.. run scoreboard players remove #hold ln 1",
    "execute if score #t ln matches 120.. unless score #hold ln matches 1.. run function " + NS + "/aim_move",
    "execute if score #t ln matches 20.. run function " + NS + "/aim_beam",
    "scoreboard players operation #tm ln = #t ln", "scoreboard players set #k ln 80", "scoreboard players operation #tm ln %= #k ln",
    f"execute if score #t ln matches 200.. if score #tm ln matches 0 unless score #hold ln matches 1.. run function {NS}/aim_fire",
    f"execute as {P} at @s if block ~ ~ ~ water unless entity @s[{CAVE_SEL}] run function {NS}/fell",
    # 檢查點
    *[f"execute positioned {xyz(CPS[i])} as {P.replace(']', f',distance=..3,scores={{ln_cp={i - 1}}}]')} run function {NS}/cp{i}" for i in (1, 2)],
    # 狐狸被震倒（窄路）
    f"execute if score #fox ln matches 0 positioned {xyz(A['narrow'])} if entity {P.replace(']', ',distance=..9]')} run function {NS}/fox_down",
    f"execute if score #fox ln matches 1 run function {NS}/fox_wait",
    # 全員進洞
    f"execute if score #t ln matches 140.. if entity {P} if entity @a[gamemode=adventure] run function {NS}/cave_check",
])
fn("cave_check", [
    "scoreboard players set #out ln 0",
    f"execute as {P} unless entity @s[{CAVE_SEL}] run scoreboard players add #out ln 1",
    f"execute if score #out ln matches 0 run function {NS}/to_s7",
])
for i in (1, 2):
    fn(f"cp{i}", [f"scoreboard players set @s ln_cp {i}",
                  f"execute if score #seg ln matches {i - 1} run tp @e[tag=ln_ally] {xyz(CPS[i])}",
                  f"execute if score #seg ln matches {i - 1} run scoreboard players set #seg ln {i}",
                  f"title @s actionbar {jtext({'text': '檢查點', 'color': '#A0E0A0'})}"])
NAR = A["narrow"]
BARRIER = "fill 42 86 1274 43 90 1274"          # 狐狸南側（前方）一道隱形牆：要扶起她才過得去
fn("fox_down", [
    "scoreboard players set #fox ln 1", "scoreboard players set #fx ln 0",
    f"particle minecraft:explosion {NAR[0]} {NAR[1] + 1} {NAR[2] + 4} 1 1 1 0 3 force @a",
    f"playsound lnai:sfx.boom master @a {xyz(NAR)} 4 0.8",
    f"tp @e[tag=ln_fox] {xyz(NAR)} 90 0",
    "execute as @e[tag=ln_fox] run data merge entity @s {NoAI:1b}",
    "lnhud anim @e[tag=ln_fox] sit_pilot",
    f"particle minecraft:electric_spark {xyz(NAR)} 0.3 0.3 0.3 0.3 40 force @a",
    f"{BARRIER} barrier replace air",
    disp((42.1, 88, 1274.1), "cobbled_deepslate", ["c2_rubble"], (0, 0, 0), (1.0, 1.1, 0.8), rot=(15, 0), vr=4),
    disp((43.0, 88, 1274.2), "deepslate", ["c2_rubble"], (0, 0, 0), (0.9, 0.8, 0.9), rot=(-20, 0), vr=4),
    disp((42.6, 88.9, 1274.0), "cobbled_deepslate", ["c2_rubble"], (0, 0, 0), (0.7, 0.6, 0.7), rot=(40, 0), vr=4),
    "particle minecraft:block cobbled_deepslate 42.9 89 1274.4 1 1 0.4 0 60 force @a",
    button("c2_foxbtn", NAR, 1.6, 1.6),
    label("c2_foxlbl", (NAR[0] - 0.5, NAR[1], NAR[2] - 0.5), "扶起狐狸（右鍵）", "#8CE08C", dy=1.8),
    event("evt_fox_down"),
])
fn("fox_wait", [
    "scoreboard players add #fx ln 1",
    f"execute as @e[tag=c2_foxbtn] if data entity @s interaction run function {NS}/fox_up",
    f"execute if score #fx ln matches 160.. run function {NS}/fox_tank",
])
fox_release = ["scoreboard players set #fox ln 2", "kill @e[tag=c2_foxbtn]", "kill @e[tag=c2_foxlbl]", f"{BARRIER} air replace barrier",
               "kill @e[tag=c2_rubble]", "particle minecraft:block cobbled_deepslate 42.9 88.5 1274.4 1 0.6 0.4 0 50 force @a",
               "playsound minecraft:block.deepslate.break master @a 42.9 88 1274.4 1.5 0.7",
               "lnhud anim @e[tag=ln_fox] stop", "execute as @e[tag=ln_fox] run data merge entity @s {NoAI:0b}"]
fn("fox_up", fox_release + [event("evt_fox_up")])
fn("fox_tank", fox_release + [f"tp @e[tag=ln_tank] {NAR[0]} {NAR[1]} {NAR[2] - 1.5}", event("evt_fox_tank")])

# ---- 7 海蝕洞：結尾
fn("to_s7", [
    *goto(7),
    "kill @e[tag=c2_aim]", "kill @e[tag=c2_node]",
    f"tp @e[tag=ln_ally] {xyz(CAVE)}",
    "lnhud waypoint @a clear",
    "lnhud objective @a",
    *boom(A["cave_mouth"], vol=8),
    "fill 43 64 1260 43 66 1265 cobbled_deepslate",
    "fill 42 67 1259 43 68 1266 cobbled_deepslate",
    "setblock 43 65 1262 air", "setblock 43 66 1262 air",
    "lnhud tint @a 80FFFFFF 20 flash",
    "lnhud music @a ch05_after 80",
    f"execute if score #esc ln matches 3.. run lnhud cutscene @a ln:ch02_ending_all",
    f"execute if score #esc ln matches 1..2 run lnhud cutscene @a ln:ch02_ending_esc",
    f"execute if score #esc ln matches 0 run lnhud cutscene @a ln:ch02_ending_noesc",
])
fn("s7", [f"function {NS}/embers"])
fn("finish", [
    "scoreboard players set #stage ln 8",
    "scoreboard players set #done2 ln 1",
    "bossbar set ln:obj visible false",
    f"schedule function {NS}/to_lobby 20t replace",
])
fn("to_lobby", [
    f"function {NS}/cleanup",
    "lnhud tint @a FF000000 40",
    "schedule function ln:lobby/enter 50t replace",
])

# ---- 全隊倒地
fn("wipe", [
    "kill @e[tag=ln_enemy]",
    *REFILL,
    f"execute if score #stage ln matches 1 run tp {P} {xyz(OP_IN)}",
    f"execute if score #stage ln matches 1 run function {NS}/saboteurs",
    f"execute if score #stage ln matches 1 run scoreboard players set #rep ln 0",
    f"execute if score #stage ln matches 2 run function {NS}/to_roof",
    f"execute if score #stage ln matches 4 run function {NS}/wipe4",
    f"execute if score #stage ln matches 6 run function {NS}/wipe6",
])
fn("wipe4", [
    "execute as @a[tag=c2_op] run function " + NS + "/seat_off",
    f"function {NS}/to_roof",
    # 充能中倒地：這一發照算，從下一次充能前的間隔重新開始（留 10 秒準備）
    *[f"execute if score #ph ln matches 2 if score #ci ln matches {ci} run function {NS}/fire{ci}" for ci in (1, 2, 3)],
    f"execute if score #ph ln matches 3 run scoreboard players set #pt ln {GAP - 10 * TPS}",
    f"execute if score #ph ln matches 1 run scoreboard players set #pt ln 0",
    f"function {NS}/sniper",
])
fn("wipe6", [
    "execute positioned 0 0 0 run function ln:build/ch02_path",
    *[f"execute if score #seg ln matches {i} run tp {P} {xyz(CPS[i])}" for i in range(3)],
    *[f"execute if score #seg ln matches {i} run tp @e[tag=ln_ally] {xyz(CPS[i])}" for i in range(3)],
    *[f"execute if score #seg ln matches {i} run scoreboard players set #ai ln {max(0, CP_IDX[i] - 4)}" for i in range(3)],
    *[f"execute if score #seg ln matches {i} run tp @e[tag=c2_aim] {xyz(ROUTE[max(0, CP_IDX[i] - 4)])}" for i in range(3)],
    "scoreboard players operation @a ln_cp = #seg ln",
    "scoreboard players set #hold ln 0",
    "scoreboard players set #t ln 160",
    # 狐狸：還沒扶起來就全滅 → 拿掉隱形牆、讓她站起來，下次經過窄路再倒一次；已經扶起來的就不再重演
    f"execute if score #fox ln matches 1 run {BARRIER} air replace barrier",
    "execute if score #fox ln matches 1 run kill @e[tag=c2_foxbtn]", "execute if score #fox ln matches 1 run kill @e[tag=c2_foxlbl]",
    "execute if score #fox ln matches 1 run kill @e[tag=c2_rubble]",
    "execute if score #fox ln matches 1 run lnhud anim @e[tag=ln_fox] stop",
    "execute if score #fox ln matches 1 as @e[tag=ln_fox] run data merge entity @s {NoAI:0b}",
    "execute if score #fox ln matches 1 run scoreboard players set #fox ln 0",
    event("evt_s6_fail"),
])
fn("tick", [
    "scoreboard players add #t ln 1",
    *[f"execute if score #stage ln matches {i} run function {NS}/s{i}" for i in (1, 2, 3, 4, 5, 6, 7, 10)],
    *[f"execute if score #sk{k} ln matches 1.. run function {NS}/sink{k}" for k in range(1, 6)],
    *[f"execute if score #ek{k} ln matches 1.. run function {NS}/flee{k}" for k in range(1, 4)],
])
fn("s9", [f"function {NS}/embers"])
files["tick"] = files["tick"].replace("scoreboard players add #t ln 1\n", "scoreboard players add #t ln 1\nexecute if score #stage ln matches 9 run function ln:ch02/s9\n")

# ================================================================== 寫檔
if OUT.exists():
    shutil.rmtree(OUT)
for name, body in files.items():
    p = OUT / f"{name}.mcfunction"
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text(body, encoding="utf-8")
print(f"已產生 {len(files)} 個函式到 {OUT.relative_to(ROOT)}")
print("巨砲朝向：艦隊", round(YAW0, 1), "各艦", [round(y, 1) for y in SHIP_YAW], "觀測站", round(YAW_OP, 1))
