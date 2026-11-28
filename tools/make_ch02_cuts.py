"""第二章過場 → levels/cutscenes/ch02_intro.json、ch02_reveal.json、ch02_barrage.json

開場（約 24 秒，docs/第二章劇本.md「開場過場」）
  Shot 1（0～8 秒）  觀測站窗外往海面看：霧在散，海平線上的艦隊燈光。章節標題。
  Shot 2（8～15 秒） 轉回南邊：剛被炸過的砲台還在冒煙，腳下的低頻嗡鳴。
  Shot 3（15～24 秒）觀測站裡：狐狸拍話筒，沒聲音。鏡頭回到玩家眼睛。結束時 ln:ch02/begin。
  第一章結尾海神已經接上線、要座標；第二章開場線路被切斷，所以從斷訊開始。
巨砲現身（約 15 秒）：屋頂往西南邊的雪山看，望遠鏡般拉近；動畫由 ln:ch02/s3 跑。結束時 ln:ch02/to_s4。
連射（約 18 秒）：屋頂往海面看，剩下的大船一艘艘被打沉；動畫由 ln:ch02/s5 跑。結束時 ln:ch02/to_s6。

執行：python tools/make_ch02_cuts.py，再執行 python tools/build_level.py（編進資料包）
"""
import json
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
c.key(0, [OX + 4.5, OY + 2.2, OZ + 0.5], FLEET, fov=58, handheld=0.4)
c.key(8, [OX + 12, OY + 5, OZ + 2], FLEET, fov=50)
BATT = [20, 124, 1320]
c.key(8, [OX + 9, OY + 9, OZ + 5], BATT, cut=True, fov=60, handheld=0.5)
c.key(15, [OX + 7, OY + 7, OZ + 8], BATT, fov=56)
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
c.say(1.0, "海神", "（無線電）……獵犬，座標……我需要……", 4)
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

# ====================================================================== 巨砲現身
r = Cut()
EYE = [SEAT[0], SEAT[1] + 1.7, SEAT[2]]
GUN = [GX + 0.5, GY + 8, GZ + 0.5]
r.key(0, EYE, GUN, fov=60, handheld=0.3)
r.key(3, EYE, GUN, fov=22)
r.key(12, [EYE[0] + 0.3, EYE[1] + 0.2, EYE[2]], [GUN[0], GUN[1] + 6, GUN[2]], fov=18, handheld=0.5)
r.key(16, [EYE[0] + 0.3, EYE[1] + 0.2, EYE[2]], [GUN[0], GUN[1] + 6, GUN[2]], fov=26)
r.key(17, "player", fov="player")
r.shake(1, 40, 0.8)
r.shake(5, 120, 0.5)
r.say(9.5, "狐狸", "……那是電磁軌道砲。整座山就是它的砲座。", 3.5)
r.say(12.2, "戰車", "我們炸了一整晚的雷達，結果正主在這裡？", 3)
r.say(14.6, "海神", "（無線電）看到了。全艦，目標座標已傳送，開火！", 2.6)
r.at(16.8, "function ln:ch02/to_s4")
r.dump("ch02_reveal", letterbox=0.11, fade_in=10, fade_out=0, protect=True, freeze=["ln_ally"])

# ====================================================================== 連射
b = Cut()
SEA = [175, 66, 1390]
b.key(0, EYE, [GX + 0.5, GY + 16, GZ + 0.5], fov=30, handheld=0.3)
b.key(2.5, EYE, [GX + 0.5, GY + 16, GZ + 0.5], fov=24)
b.key(2.5, [OX + 5, OY + 6, OZ], SEA, cut=True, fov=48, handheld=0.4)
b.key(17, [OX + 8, OY + 7, OZ + 2], [178, 64, 1450], fov=40)
b.key(18.5, "player", fov="player")
b.say(0.5, "狐狸", "鏡頭關起來了……它不用瞄了，它在連射！", 3.5)
b.say(4.5, "海神", "（無線電）獵犬，夠了。快走。", 3)
b.say(8.0, "海神", "（無線電）我把巨砲的資料和指揮部的最後命令，用這個頻率發給你們了。記住它。", 5)
b.say(13.2, "狐狸", "收到了。", 2)
b.say(15.6, "戰車", "……海神？海神！", 2.5)
b.say(17.4, "白鴉", "他走了。", 2)
b.at(15.0, "execute as @a at @s run playsound lnai:sfx.radio_off master @s ~ ~ ~ 1 0.5")
b.shake(15.0, 30, 0.6)
b.at(18.4, "function ln:ch02/to_s6")
b.dump("ch02_barrage", letterbox=0.11, fade_in=10, fade_out=0, protect=True, freeze=["ln_ally"])
