"""第二章過場 → levels/cutscenes/ch02_intro.json、ch02_reveal.json、ch02_barrage.json

開場（約 24 秒，docs/第二章劇本.md「開場過場」）
  Shot 1（0～8 秒）  觀測站窗外往海面看：霧在散，海平線上的艦隊燈光。章節標題。
  Shot 2（8～15 秒） 轉回南邊：剛被炸過的砲台還在冒煙，腳下的低頻嗡鳴。
  Shot 3（15～24 秒）觀測站裡：狐狸拍話筒，沒聲音。鏡頭回到玩家眼睛。結束時 ln:ch02/begin。
  第一章結尾海神已經接上線、要座標；第二章開場線路被切斷，所以從斷訊開始。
巨砲現身（約 48 秒）：山崩、巨砲衝出地面、上鎖亮燈，第一發打沉先鋒艦，艦隊反擊打在護盾上；動畫由 ln:ch02/s3 跑。結束時 ln:ch02/to_s4。
連射（約 18 秒）：屋頂往海面看，剩下的大船一艘艘被打沉；動畫由 ln:ch02/s5 跑。結束時 ln:ch02/to_s6。

執行：python tools/make_ch02_cuts.py，再執行 python tools/build_level.py（編進資料包）
"""
import json
import math
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
A = json.loads((ROOT / "generators/out/cliff_post.json").read_text(encoding="utf-8"))
BC = json.loads((ROOT / "generators/out/blackstone_coast.json").read_text(encoding="utf-8"))
S = 20
COL = {"白鴉": "#55FFFF", "戰車": "#FFAA00", "狐狸": "#55FF55", "海神": "#00AAAA", "守夜人": "#FF5555", "目標": "#FFFF55"}
OX, OY, OZ = BC["observation_post"]
GX, GY, GZ = A["gun"]
SEAT = A["seat"]
P = "@a[gamemode=adventure]"


class Cut:
    def __init__(self):
        self.cam, self.subs, self.cmds, self.moves, self.shakes, self.titles = [], [], [], [], [], []

    def key(self, t, pos, look=None, **kw):
        k = {"t": int(t * S), "pos": pos}
        if look:
            k["look_at"] = look
        k.update(kw)
        self.cam.append(k)

    def at(self, t, *run):
        for r in run:
            self.cmds.append({"at": int(t * S), "run": r})

    def say(self, t, who, text, dur=4.5):
        self.subs.append({"at": int(t * S), "dur": int(dur * S), "who": who, "color": COL.get(who, "#F2F0EA"), "text": text})

    def shake(self, t, dur=6, amp=1.2):
        self.shakes.append({"at": int(t * S), "dur": dur, "amp": amp})

    def dump(self, name, **extra):
        data = {"_說明": "第二章過場（由 tools/make_ch02_cuts.py 產生，請改腳本）", **extra,
                "camera": self.cam, "shakes": self.shakes, "subtitles": self.subs, "moves": self.moves,
                "commands": sorted(self.cmds, key=lambda c: c["at"]), "titles": self.titles}
        out = ROOT / f"levels/cutscenes/{name}.json"
        out.write_text(json.dumps(data, ensure_ascii=False, indent=1), encoding="utf-8")
        print(f"{out.relative_to(ROOT)}：{len(self.cam)} 個鏡頭關鍵格、{len(self.cmds)} 個指令、{len(self.subs)} 句字幕")


# ====================================================================== 開場
c = Cut()
FLEET = [172, 66, 1380]
# 鏡頭放在觀測站東邊的崖邊往外推：南邊那座岩丘（z 1277～1295，最高 y 133）和平台會擋住往艦隊的視線
c.key(0, [OX + 18, OY + 3, OZ - 4], FLEET, fov=58, handheld=0.4)
c.key(8, [OX + 27, OY + 6, OZ - 2], FLEET, fov=50)
BATT = [20, 124, 1320]
# 從岩丘上方越過去看南邊冒煙的砲台（岩丘頂 y 133）
c.key(8, [OX + 12, OY + 29, OZ + 4], BATT, cut=True, fov=60, handheld=0.5)
c.key(15, [OX + 8, OY + 27, OZ + 9], BATT, fov=56)
FOX = [OX - 0.8, OY + 0.9, OZ - 1.2]
c.key(15, [OX + 1.5, OY + 1.7, OZ + 1.8], FOX, cut=True, fov=62, handheld=0.6)
c.key(21, [OX + 1.0, OY + 1.6, OZ + 1.2], FOX, fov=56)
c.key(24, "player", fov="player")
c.at(0,
     f"tp {P} {OX + 0.5} {OY} {OZ + 2.5} 180 0",
     f"tp @e[tag=ln_tank] {OX + 1.4} {OY} {OZ - 1.4} -135 10",
     f"tp @e[tag=ln_fox] {OX - 0.8} {OY} {OZ - 1.2} -110 20",
     f"tp @e[tag=ln_baiya] {OX + 2.3} {OY} {OZ + 1.3} -90 0",
     "lnhud anim @e[tag=ln_fox] wrist_tap")
c.titles.append({"at": int(1 * S), "dur": int(5 * S), "text": "第二章　海岸線的葬禮", "sub": "懸崖觀測站"})
c.at(0.3, "execute as @a at @s run playsound lnai:sfx.radio_on master @s ~ ~ ~ 1 0.7")
c.say(1.0, "海神", "（有線）……獵犬，座標……我需要……", 4)
c.at(5.0, "execute as @a at @s run playsound lnai:sfx.radio_off master @s ~ ~ ~ 1 0.6")
for i in range(0, 24, 2):
    for (x, y, z) in [(22, 128, 1300), (12, 123, 1340), (18, 127, 1318), (50, 109, 1372)]:
        c.at(i, f"particle minecraft:campfire_signal_smoke {x} {y} {z} 1 0.5 1 0.02 4 force @a",
             f"particle minecraft:flame {x} {y} {z} 1.2 0.4 1.2 0.02 10 force @a")
c.at(9, "execute as @a at @s run playsound minecraft:entity.warden.heartbeat master @s ~ ~-6 ~ 2 0.5")
c.at(11, "execute as @a at @s run playsound minecraft:block.beacon.ambient master @s ~ ~ ~ 1.5 0.5")
c.shake(9, 20, 0.4)
c.say(9.5, "狐狸", "……斷了。有線線路也是死的。", 3.6)
c.say(13.5, "狐狸", "不是壞掉，是被人切斷的。斷口在崖下。", 4)
c.say(18.5, "白鴉", "那就把它接回來。", 3)
c.at(23.8, "lnhud anim @e[tag=ln_fox] stop", "function ln:ch02/begin")
c.dump("ch02_intro", letterbox=0.11, fade_in=20, fade_out=0, protect=True, freeze=["ln_ally"])

# ====================================================================== 接線完成（S1 → S2，剪掉走回觀測站的路）
f = Cut()
BOXP = A["box_a"]
f.key(0, [BOXP[0] - 2.5, BOXP[1] + 1.6, BOXP[2] + 2.5], [BOXP[0] + 0.5, BOXP[1] + 0.8, BOXP[2] + 0.5], fov=60, handheld=0.5)
f.key(4, [BOXP[0] - 3.5, BOXP[1] + 2.2, BOXP[2] + 3.5], [BOXP[0] + 0.5, BOXP[1] + 0.8, BOXP[2] + 0.5], fov=56)
ROOFV = [OX + 0.5, OY + 5.6, OZ + 3]
f.key(4, [OX + 6, OY + 7, OZ + 6], ROOFV, cut=True, fov=58, handheld=0.4)
f.key(12, [OX + 1, OY + 9, OZ + 3], [GX + 0.5, GY + 4, GZ + 0.5], fov=52)
f.key(14, "player", fov="player")
f.at(0, f"particle minecraft:electric_spark {BOXP[0] + 0.5} {BOXP[1] + 1} {BOXP[2] + 0.5} 0.5 1 0.5 0.4 60 force @a")
f.say(0.3, "狐狸", "通了！海神，這裡是獵犬，聽得到嗎？", 3.5)
f.say(3.9, "海神", "（有線）……獵犬！線又通了。艦隊這邊所有無線電都被蓋台，這條海底電纜是唯一的聯絡管道。", 4.5)
f.say(8.6, "海神", "（有線）有東西在鎖定艦隊，但我們看不到是什麼。給我座標。", 3.2)
f.at(4, "function ln:ch02/to_roof")
f.at(13.8, "function ln:ch02/to_s2")
f.dump("ch02_fixed", letterbox=0.11, fade_in=10, fade_out=0, protect=True, freeze=["ln_ally"])

# ====================================================================== 巨砲現身＋第一發＋反擊失敗（護盾），約 48 秒
# 動畫由 ln:ch02/s3 跑（時間表寫在 build_ch02.py 的 SH0 上面），這裡只管鏡頭、字幕和震動。字幕時間照語音長度排，不重疊。
#   0～4.8     屋頂 → 山坡空拍：山在震、雪崩、裂縫冒藍光
#   4.8～11    山腳仰角：砲衝出地面（5 秒）、頂到位（7.5 秒）、砲管往前伸出來、上鎖（9.5 秒）、燈條由後往前亮
#   11～14.9   沿著砲管推到瞄準鏡頭（12 秒亮藍光）
#   14.9～20.6 回到屋頂：隊友的背影在前景，巨砲在遠方（探照燈燈座留在畫面外）
#   20.6～23.4 巨砲後上方，砲管指著海面：充能（20 秒）、開火（22.2 秒）
#   23.4～27.2 海面：先鋒艦雷霆號連環爆炸、起火，後面的艦隊發射飛彈（26.6 秒）
#   27.2～32   側面：飛彈打在護盾上（28.6 秒）
#   32～40.2   屋頂望遠：瞄準鏡頭特寫（守夜人）
#   40.2～45   瞄準鏡頭近拍（狐狸）
#   45～47.7   白鴉和探照燈
r = Cut()
YAW0 = -math.degrees(math.atan2(172 - (GX + 0.5), 1377 - (GZ + 0.5)))
FW = (-math.sin(math.radians(YAW0)), math.cos(math.radians(YAW0)))     # 砲口方向（水平）
NS_ = (FW[1], -FW[0])                                                    # 砲管北側（觀測站那一側）
if NS_[1] > 0:
    NS_ = (-NS_[0], -NS_[1])


def gun_pt(fwd, side, h):
    """巨砲模型座標 → 世界座標（fwd 沿砲管、side 往北側、h 從地面算）"""
    return [round(GX + 0.5 + FW[0] * fwd + NS_[0] * side, 1), GY + h, round(GZ + 0.5 + FW[1] * fwd + NS_[1] * side, 1)]


EYE = [SEAT[0], SEAT[1] + 1.7, SEAT[2]]
GUN = [GX + 0.5, GY + 8, GZ + 0.5]
LENS = gun_pt(1, 0, A["lens_h"])
VANP = [141.5, 64, 1386.5]
r.key(0, [EYE[0] + 0.5, EYE[1] + 1.2, EYE[2] - 0.5], GUN, fov=48, handheld=0.5)
r.key(2.4, [EYE[0] + 0.5, EYE[1] + 1.2, EYE[2] - 0.5], GUN, fov=40)
r.key(2.4, [8, 150, 1386], [GX + 0.5, GY - 2, GZ + 0.5], cut=True, fov=56, handheld=0.6)
r.key(4.8, [4, 150, 1390], [GX + 0.5, GY - 2, GZ + 0.5], fov=52)
r.key(4.8, [18, 126, 1417], [GX + 0.5, GY + 2, GZ + 0.5], cut=True, fov=70, handheld=0.8)
r.key(8.5, [16, 128, 1414], [GX + 0.5, GY + 9, GZ + 0.5], fov=70)
r.key(11, [13, 130, 1410], gun_pt(20, 0, 11), fov=66)
r.key(11, gun_pt(40, 10, 18), LENS, cut=True, fov=48, handheld=0.3)
r.key(14.9, gun_pt(12, 8, 18.5), LENS, fov=40)
# 戰車和白鴉分站視線兩側，巨砲夾在兩人中間
ROOFCAM = [24.3, 117.0, 1262.0]
r.key(14.9, ROOFCAM, [GX + 0.5, 133, GZ + 0.5], cut=True, fov=42, handheld=0.3)
r.key(20.6, [ROOFCAM[0], ROOFCAM[1] + 0.1, ROOFCAM[2] + 0.6], [GX + 0.5, 135, GZ + 0.5], fov=37)
# 從砲管北側後上方看：砲管斜斜指向雷霆號（正後方的話船會被砲塔擋住）
r.key(20.6, gun_pt(-12, 14, 32), VANP, cut=True, fov=58, handheld=0.4)
r.key(23.4, gun_pt(-14, 15, 33), VANP, fov=54)
r.key(23.4, [125, 70, 1395], [VANP[0], 66, VANP[2]], cut=True, fov=62, handheld=0.5)
r.key(27.2, [122, 72, 1399], [VANP[0] + 8, 67, VANP[2] - 3], fov=66)
r.key(27.2, gun_pt(30, 45, 10), gun_pt(64, 0, 13), cut=True, fov=70, handheld=0.4)
r.key(32, gun_pt(27, 47, 12), gun_pt(62, 0, 13), fov=66)
r.key(32, [EYE[0], EYE[1] + 1.0, EYE[2]], LENS, cut=True, fov=18, handheld=0.4)
r.key(40.2, [EYE[0], EYE[1] + 1.0, EYE[2]], LENS, fov=13)
r.key(40.2, gun_pt(10, -6, 15), LENS, cut=True, fov=50, handheld=0.3)
r.key(45, gun_pt(7, -5, 16), LENS, fov=44)
BAIYA = [22.5, 115, 1268.3]
r.key(45, [23.0, 117.0, 1271.6], [23.0, 116.4, 1268.2], cut=True, fov=58, handheld=0.3)
r.key(47.6, [23.2, 117.0, 1271.2], [23.0, 116.4, 1268.2], fov=54)
r.key(47.8, "player", fov="player")
# 隊友站到屋頂南側的矮牆後、面向巨砲（S4 開始時 to_roof 會放回原位）
r.at(0, f"tp @e[tag=ln_baiya] {BAIYA[0]} {BAIYA[1]} {BAIYA[2]} 11 0", "tp @e[tag=ln_tank] 24.3 115 1268.2 11 0", "tp @e[tag=ln_fox] 20.5 115 1265.5 11 -5")
r.shake(0.5, 90, 0.5)
r.shake(5.0, 50, 1.1)
r.shake(9.5, 12, 1.6)
r.shake(22.2, 12, 1.3)
r.shake(28.6, 16, 0.7)
r.say(11.4, "狐狸", "……那是電磁軌道砲。整座山就是它的砲座。", 3.3)
r.say(14.9, "戰車", "我們炸了一整晚的雷達，結果正主在這裡？", 3.8)
r.say(18.8, "海神", "（有線）看到了。全艦，鎖定目標，準備——", 3.5)
r.say(24.0, "海神", "（有線）雷霆號被擊沉了！全艦開火！", 2.6)
r.say(29.6, "海神", "（有線）命中……不，等一下。", 2.0)
r.say(31.8, "狐狸", "是護盾！飛彈根本打不進去！", 3.1)
r.say(35.1, "守夜人", "（無線電）這只是打招呼。接下來，一艘一艘來。", 5.0)
r.say(40.4, "狐狸", "難怪他說不需要雷達……它是靠砲管上面那顆鏡頭在瞄準！", 4.5)
r.say(45.2, "白鴉", "屋頂有探照燈。把它照瞎。", 2.2)
r.at(47.6, "function ln:ch02/to_s4")
r.dump("ch02_reveal", letterbox=0.11, fade_in=10, fade_out=0, protect=True, freeze=["ln_ally"])

# ====================================================================== 連射（過載盲射：鐵蓋擋住燈，打不準，但船太近了）
b = Cut()
SEA = [175, 66, 1390]
b.key(0, EYE, [GX + 0.5, GY + 16, GZ + 0.5], fov=30, handheld=0.3)
b.key(2.5, EYE, [GX + 0.5, GY + 16, GZ + 0.5], fov=24)
b.key(2.5, [OX + 24, OY + 6, OZ - 4], SEA, cut=True, fov=48, handheld=0.4)
b.key(17, [OX + 28, OY + 7, OZ - 2], [178, 64, 1450], fov=40)
# 最後一鏡：海平線上，逃走的護衛艇燈光還在（逃了幾艘就有幾盞）
b.key(17, [OX + 9, OY + 8, OZ + 1], [222, 63, 1380], cut=True, fov=34, handheld=0.2)
b.key(21, [OX + 9, OY + 8, OZ + 1], [222, 63, 1380], fov=30)
b.key(22.5, "player", fov="player")
b.say(0.5, "狐狸", "鏡頭關起來了……它用鐵蓋擋住燈，在燒過載盲射！", 3.2)
b.say(3.8, "白鴉", "打不準……可是船太近了，總會打中。", 3)
b.say(7.0, "海神", "（有線）獵犬，夠了。快走。", 2.4)
b.say(9.6, "海神", "（有線）我把巨砲的資料和指揮部的最後命令，從這條線傳到你們的終端機了。帶著它。", 4.6)
b.say(14.3, "狐狸", "下載完了。", 1.4)
b.say(15.8, "戰車", "……海神？海神！", 2)
b.say(18.2, "白鴉", "他走了。", 2.4)
b.at(15.0, "execute as @a at @s run playsound lnai:sfx.radio_off master @s ~ ~ ~ 1 0.5")
b.shake(15.0, 30, 0.6)
b.at(22.3, "function ln:ch02/to_s6")
b.dump("ch02_barrage", letterbox=0.11, fade_in=10, fade_out=0, protect=True, freeze=["ln_ally"])

# ====================================================================== 結尾：海蝕洞（整段過場，依有沒有護衛艇逃出去分兩個版本）
ENDING = [(2, "戰車", "……全員都在？", 2.5), (5, "白鴉", "都在。", 2),
          (8, "狐狸", "（敲了敲掃描器）掃描器完了。但終端機還在……海神沉沒前傳過來的檔案，下載完了。", 6.5),
          (16, "狐狸", "裡面有一段錄音。我放出來。", 4),
          (22, "海神", "（錄音）這是海神，轉達指揮部斷訊前的最後命令。", 5),
          (28, "海神", "（錄音）啟動長夜預案。任何倖存單位，都要設法摧毀那門巨砲。第二波艦隊七十二小時後抵達。", 8),
          ("BRANCH",),
          (45, "海神", "（錄音）還有一件事。北邊河口的港市，從三天前開始有一個我方情報員在發求救訊號。他說他知道怎麼關掉那門砲。", 8),
          (54, "海神", "（錄音）獵犬……祝好運。海神，通話結束。", 4.5), (59, "戰車", "三天前？那座城市一個禮拜前就淪陷了。", 3.5),
          (63, "白鴉", "所以才要去問他。", 3), (67, "守夜人", "（無線電）艦隊沒了，獵犬。現在這片海岸上，只剩你們這幾盞小燈。", 5.5),
          (73, "守夜人", "（無線電）長夜才剛開始。晚安。", 4), (78, "狐狸", "……港市沿著海岸往北四十公里。", 3.5), (82, "白鴉", "七十二小時。夠了。走吧。", 3.5)]
BRANCH = {"all": (37, "海神", "（錄音）三艘護衛艇都趁那陣強光脫離了。等它們出了干擾範圍，指揮部就會知道巨砲的一切。", 7),
          "esc": (37, "海神", "（錄音）有護衛艇趁那陣強光脫離了。只要有一艘撐出干擾範圍，巨砲的資料就能帶回指揮部。", 7),
          "noesc": (37, "海神", "（錄音）……沒有船逃出去。你們手上這份檔案，是巨砲資料唯一的備份。", 7)}
CV = A["cave"]
for variant, br in BRANCH.items():
    e = Cut()
    e.key(0, [39.5, 65.6, 1266.2], [35, 64.8, 1262], fov=60, handheld=0.5)
    e.key(20, [38.2, 65.6, 1265.2], [35, 64.8, 1262], fov=54)
    e.key(20, [36.8, 65.7, 1259.6], [34.2, 65.2, 1261.2], cut=True, fov=50, handheld=0.4)
    e.key(45, [36.2, 65.6, 1260.2], [34.2, 65.2, 1261.2], fov=46)
    e.key(45, [33.2, 66, 1266.2], [42, 66, 1262.5], cut=True, fov=56, handheld=0.4)
    e.key(65, [33.8, 66.2, 1265.4], [42, 66, 1262.5], fov=52)
    e.key(65, [38.5, 67, 1259], [34, 65, 1264], cut=True, fov=58, handheld=0.3)
    e.key(80, [38, 67.4, 1259.6], [34, 65, 1264], fov=54)
    e.key(80, [35, 65.8, 1262.5], [43, 66.5, 1262.5], cut=True, fov=50, handheld=0.2)
    e.key(90, [36.5, 65.9, 1262.5], [43, 66.8, 1262.5], fov=44)
    for line in ENDING:
        t, who, text, dur = br if line[0] == "BRANCH" else line
        e.say(t, who, text, dur)
    e.at(0, f"tp {P} {CV[0] + 0.5} {CV[1]} {CV[2] + 2.5} 90 0",
         f"tp @e[tag=ln_tank] {CV[0] + 1.5} {CV[1]} {CV[2] - 1.5} -60 0",
         f"tp @e[tag=ln_fox] {CV[0] - 0.8} {CV[1]} {CV[2] - 0.8} -30 10",
         f"tp @e[tag=ln_baiya] {CV[0] + 3.5} {CV[1]} {CV[2] + 0.5} 90 0",
         "lnhud anim @e[tag=ln_fox] wrist_tap", "effect clear @e[tag=ln_ally] glowing")
    for i in range(0, 90, 3):
        e.at(i, f"particle minecraft:dripping_water {CV[0]} {CV[1] + 5} {CV[2]} 3 0.5 3 0 6 force @a")
    e.at(22, "execute as @a at @s run playsound lnai:sfx.radio_on master @s ~ ~ ~ 1 0.7")
    e.titles.append({"at": int(85 * S), "dur": int(5 * S), "text": "第二章　海岸線的葬禮", "sub": "完成"})
    e.at(89.8, "lnhud anim @e[tag=ln_fox] stop", "function ln:ch02/finish")
    e.dump(f"ch02_ending_{variant}", letterbox=0.11, fade_in=20, fade_out=40, protect=True, freeze=["ln_ally"])
