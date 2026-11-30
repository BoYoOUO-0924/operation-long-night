"""產生角色皮膚（Minecraft 64×64）與預覽圖。

執行：python -I tools/make_skins.py
輸出：
  mod/src/main/resources/assets/lnai/entity/skin/<id>.png   遊戲用皮膚（TaCZ NPC 的 skin id = "lnai:entity/skin/<id>.png"）
  docs/角色參考/皮膚預覽.png                                  正面＋背面放大預覽，給美術總監看
參考圖在 docs/角色參考/，設定在 docs/角色設定.md。
"""
import random
from pathlib import Path

from PIL import Image

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "mod/src/main/resources/assets/lnai/entity/skin"
PREVIEW = ROOT / "docs/角色參考/皮膚預覽.png"


def rgb(h):
    h = h.lstrip("#")
    return tuple(int(h[i:i + 2], 16) for i in (0, 2, 4)) + (255,)


# ---------------------------------------------------------------- 皮膚格子：部位 → 面 → (x, y, 寬, 高)
def box(u, v, w, h, d):
    """Minecraft 方塊 UV 展開：w=寬, h=高, d=深。"""
    return {"top": (u + d, v, w, d), "bottom": (u + d + w, v, w, d),
            "right": (u, v + d, d, h), "front": (u + d, v + d, w, h),
            "left": (u + d + w, v + d, d, h), "back": (u + d + w + d, v + d, w, h)}


def layout(slim):
    aw = 3 if slim else 4
    return {
        "head": box(0, 0, 8, 8, 8), "hat": box(32, 0, 8, 8, 8),
        "body": box(16, 16, 8, 12, 4), "jacket": box(16, 32, 8, 12, 4),
        "rarm": box(40, 16, aw, 12, 4), "rsleeve": box(40, 32, aw, 12, 4),
        "larm": box(32, 48, aw, 12, 4), "lsleeve": box(48, 48, aw, 12, 4),
        "rleg": box(0, 16, 4, 12, 4), "rpants": box(0, 32, 4, 12, 4),
        "lleg": box(16, 48, 4, 12, 4), "lpants": box(0, 48, 4, 12, 4),
    }


SIDES = ("front", "back", "right", "left")


class Skin:
    def __init__(self, seed, slim=False):
        self.img = Image.new("RGBA", (64, 64), (0, 0, 0, 0))
        self.L = layout(slim)
        self.rnd = random.Random(seed)
        self.slim = slim

    # 基本筆刷 -----------------------------------------------------------
    def px(self, part, face, x, y, c):
        fx, fy, w, h = self.L[part][face]
        if 0 <= x < w and 0 <= y < h and c is not None:
            self.img.putpixel((fx + x, fy + y), c)

    def size(self, part, face):
        return self.L[part][face][2:]

    def fill(self, part, faces, c, jitter=6, rows=None):
        faces = SIDES + ("top", "bottom") if faces == "all" else faces
        for f in ([faces] if isinstance(faces, str) else faces):
            w, h = self.size(part, f)
            for y in range(h):
                if rows and not (rows[0] <= y <= rows[1]):
                    continue
                for x in range(w):
                    self.px(part, f, x, y, self.j(c, jitter))

    def rect(self, part, face, x, y, w, h, c, jitter=4):
        for yy in range(y, y + h):
            for xx in range(x, x + w):
                self.px(part, face, xx, yy, self.j(c, jitter))

    def j(self, c, k):
        if k == 0 or c[3] == 0:
            return c
        d = self.rnd.randint(-k, k)
        return tuple(max(0, min(255, v + d)) for v in c[:3]) + (c[3],)

    def camo(self, part, faces, cols, rows=None, scale=2.2):
        """迷彩：用座標雜湊做成一塊一塊的色斑。"""
        faces = SIDES + ("top", "bottom") if faces == "all" else faces
        fx0 = {"front": 0, "right": 37, "left": 71, "back": 113, "top": 151, "bottom": 197}
        for f in ([faces] if isinstance(faces, str) else faces):
            w, h = self.size(part, f)
            for y in range(h):
                if rows and not (rows[0] <= y <= rows[1]):
                    continue
                for x in range(w):
                    n = self.noise((x + fx0[f] + sum(map(ord, part)) % 50) / scale, y / scale)
                    i = min(len(cols) - 1, int(n * len(cols)))
                    self.px(part, f, x, y, self.j(cols[i], 4))

    def noise(self, x, y):
        def h(ix, iy):
            r = random.Random(ix * 73856093 ^ iy * 19349663)
            return r.random()
        ix, iy = int(x), int(y)
        fx, fy = x - ix, y - iy
        a, b, c, d = h(ix, iy), h(ix + 1, iy), h(ix, iy + 1), h(ix + 1, iy + 1)
        top = a + (b - a) * fx
        bot = c + (d - c) * fx
        return top + (bot - top) * fy

    def clear(self, part, face, x, y, w=1, h=1):
        for yy in range(y, y + h):
            for xx in range(x, x + w):
                self.px(part, face, xx, yy, (0, 0, 0, 0))

    # 常用組件 -----------------------------------------------------------
    def boots(self, c, rows=(9, 11), sole=None):
        for leg in ("rleg", "lleg"):
            self.fill(leg, SIDES, c, 5, rows)
            self.fill(leg, "bottom", sole or c, 3)
            for f in ("front",):
                w, _ = self.size(leg, f)
                for x in range(w):  # 鞋帶
                    if x in (1, 2):
                        self.px(leg, f, x, rows[0], self.j(self.shade(c, -20), 2))
            if sole:
                self.fill(leg, SIDES, sole, 2, (11, 11))

    def hands(self, glove, skin=None, rows=(10, 11)):
        for arm in ("rarm", "larm"):
            self.fill(arm, SIDES, glove, 4, rows)
            self.fill(arm, "bottom", glove, 3)
            if skin:  # 露指手套：最下面一排露出指尖
                w, _ = self.size(arm, "front")
                for x in range(w):
                    self.px(arm, "front", x, rows[1], self.j(skin, 3))

    def kneepads(self, c, rows=(5, 6)):
        for leg in ("rleg", "lleg"):
            w, _ = self.size(leg, "front")
            self.rect(leg, "front", 0, rows[0], w, rows[1] - rows[0] + 1, c, 6)
            self.px(leg, "front", 1, rows[0], self.shade(c, 25))

    def patch(self, arm, stripe, rows=(1, 3)):
        """獵犬臂章：手臂外側（右手臂的 right 面、左手臂的 left 面）。"""
        face = "right" if arm.startswith("r") else "left"
        self.rect(arm, face, 0, rows[0], 4, rows[1] - rows[0] + 1, rgb("4a4d4f"), 3)
        self.px(arm, face, 1, rows[0], rgb("111111"))
        self.px(arm, face, 2, rows[0] + 1, rgb("111111"))
        self.px(arm, face, 1, rows[0] + 1, rgb("111111"))
        if stripe:
            for x in range(4):
                self.px(arm, face, x, rows[1], stripe)

    @staticmethod
    def shade(c, d):
        return tuple(max(0, min(255, v + d)) for v in c[:3]) + (c[3],)

    def save(self, name):
        OUT.mkdir(parents=True, exist_ok=True)
        self.img.save(OUT / f"{name}.png")
        return self


# ================================================================== 白鴉
def baiya():
    s = Skin(11)
    skin, mask, uni = rgb("c9a084"), rgb("2f3133"), rgb("44474b")
    olive, olive_d = rgb("4f5640"), rgb("3a3f2f")
    cloak = [rgb("d0d1cd"), rgb("a9aba8"), rgb("858884"), rgb("b8bab6")]
    # 頭：面罩包住整顆頭，只露眼睛那一條
    s.fill("head", "all", mask, 4)
    s.rect("head", "front", 1, 3, 6, 2, skin, 4)
    s.px("head", "front", 1, 4, rgb("e8e4dc")); s.px("head", "front", 2, 4, rgb("3b2a1e"))
    s.px("head", "front", 5, 4, rgb("3b2a1e")); s.px("head", "front", 6, 4, rgb("e8e4dc"))
    for x in (1, 2, 5, 6):
        s.px("head", "front", x, 3, rgb("3a2a20"))
    s.rect("head", "front", 2, 6, 4, 1, s.shade(mask, -8), 2)  # 面罩褶線
    # 兜帽（外層）：包住頭頂、兩側、後面，前面框住臉
    s.camo("hat", ("top", "back", "right", "left"), cloak)
    s.camo("hat", "front", cloak, rows=(0, 1))
    for y in range(2, 8):
        s.px("hat", "front", 0, y, s.j(cloak[2], 4)); s.px("hat", "front", 7, y, s.j(cloak[2], 4))
    s.rect("hat", "front", 1, 2, 6, 1, rgb("26282a"), 2)  # 兜帽內的陰影
    # 白羽毛：插在兜帽左側
    for x, y in ((5, 0), (4, 1), (4, 2), (3, 3)):
        s.px("hat", "left", x - 1, y, rgb("f2f2ee"))
    s.px("hat", "left", 4, 0, rgb("bfc2c4"))
    # 身體：深灰戰術服＋橄欖胸掛
    s.fill("body", "all", uni, 5)
    s.rect("body", "front", 1, 2, 6, 4, olive, 6)
    for x in (1, 3, 5):
        s.rect("body", "front", x, 3, 2, 1, olive_d, 3)  # 彈匣袋上緣
    s.rect("body", "front", 0, 7, 8, 1, olive_d, 3)  # 腰帶
    s.px("body", "front", 3, 7, rgb("1a1a1a")); s.px("body", "front", 4, 7, rgb("1a1a1a"))  # 扣環
    s.rect("body", "front", 1, 8, 2, 1, rgb("1c1c1c"), 2)  # 望遠鏡
    for i in range(7):  # 背帶：右肩斜到左腰
        s.px("body", "front", 6 - i, i, s.j(olive_d, 3))
    # 披風（外套層）：圍巾繞肩，背後整片垂下
    s.camo("jacket", "front", cloak, rows=(0, 1))
    s.camo("jacket", ("right", "left"), cloak, rows=(0, 10))
    s.camo("jacket", "back", cloak)
    s.camo("jacket", "top", cloak)
    for x in (0, 7):
        for y in range(2, 10):
            s.px("jacket", "front", x, y, s.j(cloak[1], 4))  # 披風前緣
    for x in (1, 4, 6):
        s.clear("jacket", "back", x, 11)  # 破爛下擺
    # 背上的長槍（裹布條）＋青色鏡片
    for i in range(10):
        x, y = 7 - i * 7 // 9, 1 + i
        s.px("jacket", "back", x, y, rgb("8a7a5c") if i % 2 else rgb("6b5c42"))
    s.px("jacket", "back", 5, 3, rgb("1d1d1d")); s.px("jacket", "back", 6, 3, rgb("3fd6d0"))
    # 手臂
    for a, sl in (("rarm", "rsleeve"), ("larm", "lsleeve")):
        s.fill(a, "all", uni, 5)
        s.camo(sl, SIDES + ("top",), cloak, rows=(0, 2))
        s.rect(a, "front", 0, 6, 4, 1, s.shade(uni, -10), 2)  # 袖口皺
    s.hands(rgb("232323"), skin)
    s.patch("larm", rgb("3fd6d0"), rows=(3, 5))
    # 腿：深灰褲、黑護膝、右腿槍套、髒靴子
    for leg, pants in (("rleg", "rpants"), ("lleg", "lpants")):
        s.fill(leg, "all", uni, 5)
        s.camo(pants, ("back",), cloak, rows=(0, 5))
        for x in (0, 3):
            s.clear(pants, "back", x, 5)
    s.camo("rpants", "right", cloak, rows=(0, 4)); s.camo("lpants", "left", cloak, rows=(0, 4))
    s.kneepads(rgb("2a2b2c"))
    s.rect("rleg", "right", 1, 1, 3, 3, olive_d, 4)  # 槍套
    s.rect("rleg", "front", 0, 2, 1, 2, olive_d, 3)
    s.fill("rleg", SIDES, rgb("5a5248"), 6, (7, 8)); s.fill("lleg", SIDES, rgb("5a5248"), 6, (7, 8))  # 泥
    s.boots(rgb("4b4036"), sole=rgb("2a241e"))
    return s.save("baiya")


# ================================================================== 戰車
def tank():
    s = Skin(22)
    skin, stub = rgb("b88a6c"), rgb("8a6a55")
    camo = [rgb("4c5236"), rgb("5f6544"), rgb("3e4230"), rgb("6b6248")]
    olive, olive_d = rgb("56583c"), rgb("40432e")
    gold, black = rgb("d4a92a"), rgb("1e1e1e")
    # 頭：短髮＋鬍渣＋疤
    s.fill("head", "all", skin, 5)
    s.fill("head", ("top", "back", "right", "left"), rgb("2e2520"), 4, None)
    s.rect("head", "right", 0, 2, 8, 6, skin, 5); s.rect("head", "left", 0, 2, 8, 6, skin, 5)
    s.rect("head", "right", 4, 2, 4, 3, rgb("2e2520"), 3); s.rect("head", "left", 0, 2, 4, 3, rgb("2e2520"), 3)
    s.rect("head", "front", 0, 6, 8, 2, stub, 6)
    s.rect("head", "front", 2, 7, 4, 1, s.shade(stub, -15), 3)
    s.px("head", "front", 1, 4, rgb("ddd6cc")); s.px("head", "front", 2, 4, rgb("2a1d15"))
    s.px("head", "front", 5, 4, rgb("2a1d15")); s.px("head", "front", 6, 4, rgb("ddd6cc"))
    for x in (1, 2, 3, 4, 5, 6):  # 濃眉、皺在一起
        s.px("head", "front", x, 3, rgb("2a1f18") if x not in (3, 4) else s.shade(skin, -25))
    s.px("head", "front", 4, 2, rgb("d9a99a"))  # 眉間疤
    s.px("head", "front", 3, 5, s.shade(skin, -20)); s.px("head", "front", 4, 5, s.shade(skin, -12))
    s.rect("head", "front", 3, 6, 2, 1, rgb("6e4a3c"), 2)  # 抿著的嘴
    # 頭盔（帽子層）：橄欖色、黃膠帶、上推的護目鏡
    s.camo("hat", ("top",), camo)
    s.camo("hat", ("back", "right", "left"), camo, rows=(0, 3))
    s.camo("hat", "front", camo, rows=(0, 0))
    for f in ("back", "right", "left"):
        w, _ = s.size("hat", f)
        for x in range(w):
            s.px("hat", f, x, 2, s.j(gold, 8))
    s.rect("hat", "front", 0, 1, 8, 1, rgb("2a2a28"), 2)  # 護目鏡框
    s.rect("hat", "front", 1, 1, 2, 1, rgb("8c9a9e"), 6); s.rect("hat", "front", 5, 1, 2, 1, rgb("8c9a9e"), 6)
    s.px("hat", "right", 7, 1, rgb("2a2a28")); s.px("hat", "left", 0, 1, rgb("2a2a28"))
    # 身體：迷彩服
    s.camo("body", "all", camo)
    s.rect("body", "front", 3, 0, 2, 1, rgb("3a3d2a"), 2)  # 領口
    # 防彈背心（外套層）＋交叉彈鏈＋黃黑警示條
    s.rect("jacket", "front", 0, 1, 8, 8, olive, 6)
    s.rect("jacket", "back", 0, 1, 8, 8, olive, 6)
    s.rect("jacket", "right", 0, 1, 4, 8, olive_d, 5); s.rect("jacket", "left", 0, 1, 4, 8, olive_d, 5)
    for x in range(1, 7):
        s.px("jacket", "front", x, 2, gold if x % 2 else black)
        s.px("jacket", "back", x, 2, gold if x % 2 else black)
    for x in (1, 3, 5):
        s.rect("jacket", "front", x, 7, 2, 2, olive_d, 4)  # 下排彈匣袋
    for y in range(3, 7):
        s.rect("jacket", "back", 1, y, 6, 1, s.shade(olive, -10 if y % 2 else 0), 3)  # MOLLE 織帶
    for i in range(8):  # 交叉彈鏈
        s.px("jacket", "front", i, i + 1, gold if i % 2 else rgb("2b2416"))
        s.px("jacket", "front", 7 - i, i + 1, gold if i % 2 == 0 else rgb("2b2416"))
    for i in range(8):
        s.px("jacket", "back", i, i + 1, gold if i % 2 else rgb("2b2416"))
    s.rect("jacket", "front", 0, 9, 8, 1, olive_d, 3)  # 戰術腰帶
    s.rect("jacket", "back", 0, 9, 8, 1, olive_d, 3)
    s.px("jacket", "front", 3, 9, rgb("151515")); s.px("jacket", "front", 4, 9, rgb("151515"))
    s.rect("jacket", "right", 0, 9, 4, 2, olive_d, 3); s.rect("jacket", "left", 0, 9, 4, 2, olive_d, 3)  # 側包
    # 手臂
    for a in ("rarm", "larm"):
        s.camo(a, "all", camo)
        s.rect(a, "front", 0, 7, 4, 1, s.shade(camo[0], -12), 2)
    s.hands(rgb("3a3a30"), skin)
    s.patch("rarm", None); s.patch("larm", None)
    # 腿
    for leg in ("rleg", "lleg"):
        s.camo(leg, "all", camo)
    s.kneepads(rgb("3d4030"))
    s.rect("rleg", "right", 1, 0, 3, 4, olive_d, 4)  # 大腿掛包
    s.rect("lleg", "left", 0, 0, 3, 3, olive_d, 4)
    s.fill("rleg", SIDES, rgb("5e5040"), 8, (8, 8)); s.fill("lleg", SIDES, rgb("5e5040"), 8, (8, 8))
    s.boots(rgb("5a4330"), sole=rgb("2e241a"))
    return s.save("tank")


# ================================================================== 狐狸（細手臂）
def fox():
    s = Skin(33, slim=True)
    skin, hair, hair_d = rgb("e3b496"), rgb("c4562a"), rgb("9a3f1d")
    olive, olive_d, shirt = rgb("4f5640"), rgb("3b402f"), rgb("5a6048")
    pants, green = rgb("55585a"), rgb("4dff6a")
    # 頭：橘紅短髮、瀏海、綠灰眼睛、淡雀斑、微笑
    s.fill("head", "all", skin, 4)
    s.fill("head", ("top", "back"), hair, 8)
    s.rect("head", "right", 0, 0, 8, 6, hair, 8); s.rect("head", "left", 0, 0, 8, 6, hair, 8)
    s.rect("head", "right", 5, 3, 3, 2, skin, 3); s.rect("head", "left", 0, 3, 3, 2, skin, 3)
    s.rect("head", "front", 0, 0, 8, 2, hair, 8)
    s.px("head", "front", 0, 2, hair); s.px("head", "front", 7, 2, hair); s.px("head", "front", 6, 2, hair_d)
    s.px("head", "front", 1, 4, rgb("f0ece4")); s.px("head", "front", 2, 4, rgb("5e7a62"))
    s.px("head", "front", 5, 4, rgb("5e7a62")); s.px("head", "front", 6, 4, rgb("f0ece4"))
    for x in (1, 2, 5, 6):
        s.px("head", "front", x, 3, hair_d)
    s.px("head", "front", 1, 5, rgb("d39a80")); s.px("head", "front", 6, 5, rgb("d39a80"))  # 雀斑
    s.px("head", "front", 3, 5, s.shade(skin, -18))
    s.px("head", "front", 3, 6, rgb("b5645a")); s.px("head", "front", 4, 6, rgb("b5645a")); s.px("head", "front", 5, 6, rgb("c97a6c"))
    # 帽子層：反戴的黑色棒球帽（帽簷在後）＋耳罩耳機＋麥克風
    cap = rgb("2a2c2c")
    s.fill("hat", "top", cap, 4)
    s.rect("hat", "front", 0, 0, 8, 1, cap, 3)
    s.rect("hat", "back", 0, 0, 8, 2, cap, 3)
    s.rect("hat", "back", 2, 2, 4, 1, rgb("1b1c1c"), 2)  # 帽簷（反戴）
    s.rect("hat", "back", 3, 1, 2, 1, hair, 4)  # 後面調節口露出頭髮
    s.rect("hat", "right", 0, 0, 8, 1, cap, 3); s.rect("hat", "left", 0, 0, 8, 1, cap, 3)
    for side in ("right", "left"):  # 耳罩
        s.rect("hat", side, 2, 3, 3, 3, rgb("4a5038"), 4)
        s.rect("hat", side, 3, 1, 1, 2, rgb("2b2e22"), 2)  # 頭帶
    s.px("hat", "front", 0, 5, rgb("2b2e22")); s.px("hat", "front", 1, 6, rgb("2b2e22"))  # 麥克風桿
    # 身體：橄欖襯衫＋輕背心＋腰間無線電；背後電子背包＋天線綠燈
    s.fill("body", "all", shirt, 5)
    s.rect("body", "front", 3, 0, 2, 2, s.shade(shirt, -15), 2)  # 領口
    s.rect("body", "front", 1, 2, 6, 5, olive, 5)
    for x in (2, 3, 4, 5):
        s.px("body", "front", x, 3, olive_d)
    s.rect("body", "front", 0, 7, 8, 1, olive_d, 3)
    s.rect("body", "front", 5, 8, 2, 2, rgb("1d1d1d"), 2); s.px("body", "front", 5, 8, green)  # 無線電
    s.rect("jacket", "back", 1, 1, 6, 8, olive_d, 5)  # 背包
    s.rect("jacket", "back", 2, 3, 4, 3, olive, 4)
    s.px("jacket", "back", 6, 0, rgb("1b1b1b")); s.px("jacket", "back", 6, 1, green)  # 天線底座＋綠燈
    for y in (6, 7, 8):
        s.px("jacket", "back", 5, y, rgb("181818"))  # 線
    s.rect("jacket", "right", 0, 1, 2, 8, olive_d, 4); s.rect("jacket", "left", 2, 1, 2, 8, olive_d, 4)
    s.rect("jacket", "top", 0, 2, 8, 2, olive_d, 3)
    # 細手臂：袖子捲到手肘，左前臂綁平板
    for a in ("rarm", "larm"):
        s.fill(a, "all", skin, 4)
        s.fill(a, SIDES + ("top",), shirt, 5, (0, 4))
        s.fill(a, SIDES, s.shade(shirt, -12), 3, (4, 4))  # 捲起的袖口
    s.hands(rgb("3a3f2e"), skin)
    for f in ("front", "left"):
        w, _ = s.size("larm", f)
        s.rect("larm", f, 0, 6, w, 3, rgb("1e1f1e"), 2)
        for x in range(1, w - 1 if w > 2 else w):
            s.px("larm", f, x, 7, green)
    s.fill("rarm", SIDES, rgb("1e1e1e"), 2, (7, 7))  # 右手腕帶
    s.rect("larm", "left", 0, 1, 4, 3, rgb("4a4d4f"), 3)
    s.px("larm", "left", 1, 1, rgb("111111")); s.px("larm", "left", 2, 2, rgb("111111"))
    for x in range(4):
        s.px("larm", "left", x, 3, green)
    # 腿：灰色工作褲、護膝、靴子
    for leg in ("rleg", "lleg"):
        s.fill(leg, "all", pants, 6)
    s.kneepads(rgb("4a4f3a"))
    s.rect("rleg", "right", 1, 1, 3, 3, olive_d, 4)
    s.rect("rleg", "front", 0, 1, 1, 4, rgb("2c2c2c"), 2)  # 腿掛帶
    s.fill("rleg", SIDES, rgb("6a6458"), 8, (8, 8)); s.fill("lleg", SIDES, rgb("6a6458"), 8, (8, 8))
    s.boots(rgb("4c4638"), sole=rgb("262420"))
    return s.save("fox")


# ================================================================== 情報官
def officer():
    s = Skin(44)
    skin, hair, navy = rgb("c8a48e"), rgb("2b2622"), rgb("262c3c")
    mud, tear = rgb("4e4236"), rgb("8a6a58")
    # 頭：憔悴、亂髮、黑眼圈、鬍渣；右耳後一塊 OK 繃（伏筆）
    s.fill("head", "all", skin, 5)
    s.fill("head", ("top", "back"), hair, 6)
    s.rect("head", "right", 0, 0, 8, 3, hair, 6); s.rect("head", "left", 0, 0, 8, 3, hair, 6)
    s.rect("head", "right", 5, 3, 3, 2, hair, 5); s.rect("head", "left", 0, 3, 3, 2, hair, 5)
    s.rect("head", "front", 0, 0, 8, 2, hair, 6)
    s.px("head", "front", 2, 2, hair); s.px("head", "front", 5, 2, hair)  # 亂瀏海
    s.px("head", "front", 1, 4, rgb("ddd8cf")); s.px("head", "front", 2, 4, rgb("3d3128"))
    s.px("head", "front", 5, 4, rgb("3d3128")); s.px("head", "front", 6, 4, rgb("ddd8cf"))
    for x in (1, 2, 5, 6):
        s.px("head", "front", x, 3, rgb("3a2f28"))
        s.px("head", "front", x, 5, rgb("8f7a74"))  # 黑眼圈
    s.rect("head", "front", 0, 6, 8, 2, rgb("9c8474"), 6)  # 鬍渣
    s.rect("head", "front", 3, 6, 2, 1, rgb("7a5650"), 2)  # 下垂的嘴角
    s.px("head", "right", 2, 5, rgb("d8b07a")); s.px("head", "right", 3, 5, rgb("d8b07a"))  # OK 繃
    s.px("hat", "top", 2, 3, hair); s.px("hat", "top", 5, 5, hair); s.px("hat", "front", 3, 0, hair)  # 翹起的頭髮
    # 身體：破舊濕透的深藍軍官制服＋鍊子＋鑰匙
    s.fill("body", "all", navy, 5)
    s.rect("body", "front", 3, 0, 2, 1, rgb("4a4d3a"), 2)  # 內衣領口
    s.px("body", "front", 1, 0, rgb("8a8f96")); s.px("body", "front", 6, 0, rgb("8a8f96"))  # 領章
    for x, y in ((2, 0), (2, 1), (3, 2), (5, 0), (5, 1), (4, 2)):
        s.px("body", "front", x, y, rgb("b8bcc0"))  # 鍊子 V 字
    s.px("body", "front", 4, 3, rgb("e6e8ea")); s.px("body", "front", 4, 4, rgb("d4d7da")); s.px("body", "front", 3, 5, rgb("c2c6ca"))  # 鑰匙
    for y in (3, 5, 7, 9):
        s.px("body", "front", 4 if y != 3 else 3, y + (1 if y == 3 else 0), rgb("14161d"))  # 鈕扣
    s.rect("body", "front", 0, 2, 2, 1, s.shade(navy, -10), 2); s.rect("body", "front", 6, 2, 2, 1, s.shade(navy, -10), 2)  # 胸袋
    s.rect("body", "front", 0, 7, 2, 1, s.shade(navy, -10), 2); s.rect("body", "front", 6, 7, 2, 1, s.shade(navy, -10), 2)
    s.fill("body", SIDES, mud, 8, (10, 11))
    for f, x, y in (("front", 7, 4), ("back", 1, 6), ("right", 2, 3), ("back", 6, 2)):
        s.px("body", f, x, y, tear)  # 破洞
    # 手臂：深藍袖子、破洞、光著手
    for a in ("rarm", "larm"):
        s.fill(a, "all", navy, 5)
        s.fill(a, SIDES, s.shade(navy, -12), 3, (9, 9))  # 袖口
    s.px("rarm", "front", 1, 4, tear); s.px("larm", "right", 2, 6, tear); s.px("larm", "back", 1, 2, tear)
    s.hands(skin)
    # 腿：深藍褲、膝蓋破洞、下半截泥、靴子
    for leg in ("rleg", "lleg"):
        s.fill(leg, "all", navy, 5)
        s.fill(leg, SIDES, mud, 8, (6, 8))
    s.px("rleg", "front", 2, 5, tear); s.px("rleg", "front", 1, 5, skin); s.px("lleg", "front", 1, 3, tear)
    s.boots(rgb("3e3128"), sole=rgb("201a15"))
    return s.save("officer")


# ================================================================== 守夜人
def nightwatch():
    s = Skin(55)
    skin, grey_hair, coat = rgb("b89a86"), rgb("9a9a98"), rgb("1c1c1e")
    red, silver = rgb("b3202a"), rgb("a8acb0")
    # 頭：灰白短髮、冷眼、臉頰舊疤
    s.fill("head", "all", skin, 4)
    s.fill("head", ("top", "back"), grey_hair, 6)
    s.rect("head", "right", 0, 0, 8, 3, grey_hair, 6); s.rect("head", "left", 0, 0, 8, 3, grey_hair, 6)
    s.rect("head", "right", 5, 3, 3, 2, grey_hair, 5); s.rect("head", "left", 0, 3, 3, 2, grey_hair, 5)
    s.px("head", "front", 5, 4, rgb("4a5258")); s.px("head", "front", 6, 4, rgb("dcd8d0"))
    for x in (5, 6):
        s.px("head", "front", x, 3, rgb("6e6a66"))
    for x, y in ((5, 5), (6, 6)):
        s.px("head", "front", x, y, rgb("d0928a"))  # 疤
    s.px("head", "front", 3, 5, s.shade(skin, -20))
    s.rect("head", "front", 2, 6, 4, 1, rgb("7a5a50"), 2)  # 抿成一線的嘴
    s.rect("head", "front", 1, 7, 6, 1, s.shade(skin, -10), 3)
    # 帽子層：黑色軍官帽（紅色滾邊、銀徽）＋左眼單眼夜視儀
    s.fill("hat", "top", coat, 3)
    for f in ("front", "back", "right", "left"):
        w, _ = s.size("hat", f)
        s.rect("hat", f, 0, 0, w, 2, coat, 3)
        for x in range(w):
            s.px("hat", f, x, 2, red)
    s.px("hat", "front", 3, 0, silver); s.px("hat", "front", 4, 0, silver); s.px("hat", "front", 3, 1, rgb("7c8084")); s.px("hat", "front", 4, 1, rgb("7c8084"))
    s.rect("hat", "front", 0, 3, 8, 1, rgb("0d0d0e"), 1)  # 帽簷
    s.rect("hat", "front", 0, 4, 4, 1, rgb("141414"), 1)  # 夜視儀殼
    s.px("hat", "front", 1, 4, rgb("ff2a2a")); s.px("hat", "front", 2, 4, rgb("c41818"))
    s.rect("hat", "right", 5, 4, 3, 1, rgb("141414"), 1)
    s.px("hat", "right", 6, 3, rgb("141414"))
    # 身體：雙排扣黑色長大衣、紅領章、紅肩章滾邊、腰帶與銀扣
    s.fill("body", "all", coat, 4)
    s.px("body", "front", 1, 0, red); s.px("body", "front", 6, 0, red); s.px("body", "front", 1, 1, red); s.px("body", "front", 6, 1, red)
    s.px("body", "front", 3, 0, rgb("0c0c0c")); s.px("body", "front", 4, 0, rgb("0c0c0c"))
    for y in (2, 4, 6, 9):
        s.px("body", "front", 2, y, rgb("3a3a3c")); s.px("body", "front", 5, y, rgb("3a3a3c"))  # 雙排扣
    s.rect("body", "front", 0, 7, 8, 1, rgb("101010"), 1)
    s.rect("body", "back", 0, 7, 8, 1, rgb("101010"), 1)
    s.rect("body", "right", 0, 7, 4, 1, rgb("101010"), 1); s.rect("body", "left", 0, 7, 4, 1, rgb("101010"), 1)
    s.px("body", "front", 3, 7, silver); s.px("body", "front", 4, 7, silver)
    s.rect("body", "right", 1, 8, 2, 3, rgb("0a0a0a"), 1)  # 槍套
    for y in range(8, 12):
        s.px("body", "back", 4, y, rgb("0e0e0e"))  # 背後開衩
    s.fill("jacket", "top", coat, 3)
    # 手臂：大衣袖、寬袖口、黑手套、紅肩章滾邊
    for a in ("rarm", "larm"):
        s.fill(a, "all", coat, 4)
        s.fill(a, SIDES, rgb("141416"), 2, (8, 9))
        s.fill(a, "top", coat, 2)
    w, _ = s.size("rarm", "top")
    for x in range(w):
        s.px("rarm", "top", x, 3, red); s.px("larm", "top", x, 3, red)
    s.hands(rgb("0f0f10"))
    # 腿：大衣下擺蓋到膝下（褲子層），黑長靴
    for leg, p in (("rleg", "rpants"), ("lleg", "lpants")):
        s.fill(leg, "all", rgb("151517"), 3)
        s.fill(p, SIDES, coat, 4, (0, 7))
        s.fill(p, SIDES, rgb("2a2620"), 6, (7, 7))  # 下擺的泥
    s.clear("rpants", "front", 3, 0, 1, 8); s.clear("lpants", "front", 0, 0, 1, 8)  # 前開襟
    s.boots(rgb("101011"), rows=(8, 11), sole=rgb("2a2620"))
    return s.save("nightwatch")


# ================================================================== 敵軍士兵
def enemy():
    s = Skin(66)
    camo = [rgb("23252a"), rgb("2e3138"), rgb("1b1c20"), rgb("34363c")]
    gear, gear_d, red = rgb("2b2c2e"), rgb("1c1d1f"), rgb("b3202a")
    eye = rgb("ff3030")
    # 頭：整顆被防毒面具包住，兩個紅色圓鏡片、中間濾罐
    s.fill("head", "all", rgb("18191b"), 3)
    s.rect("head", "front", 1, 3, 2, 2, eye, 0); s.rect("head", "front", 5, 3, 2, 2, eye, 0)
    s.px("head", "front", 1, 3, rgb("ff8a7a")); s.px("head", "front", 5, 3, rgb("ff8a7a"))  # 反光
    s.rect("head", "front", 3, 5, 2, 2, rgb("2c2d30"), 2); s.px("head", "front", 3, 6, rgb("0c0c0c")); s.px("head", "front", 4, 6, rgb("0c0c0c"))
    s.rect("head", "front", 6, 6, 2, 2, rgb("232427"), 2)  # 側邊濾罐
    s.rect("head", "left", 0, 5, 3, 2, rgb("232427"), 2)
    # 帽子層：黑色戰術頭盔＋夜視鏡座＋耳罩
    s.fill("hat", "top", rgb("1f2023"), 3)
    for f in SIDES:
        w, _ = s.size("hat", f)
        s.rect("hat", f, 0, 0, w, 2, rgb("1f2023"), 3)
    s.rect("hat", "front", 3, 0, 2, 2, rgb("101012"), 1)  # 夜視鏡座
    for side in ("right", "left"):
        s.rect("hat", side, 3, 3, 3, 3, rgb("3b3e35"), 3)  # 耳罩
        s.px("hat", side, 1, 1, rgb("0f0f10")); s.px("hat", side, 6, 1, rgb("0f0f10"))  # 側軌
    # 身體：深色迷彩＋黑色板甲背心、彈匣袋；背後背包
    s.camo("body", "all", camo)
    s.rect("jacket", "front", 0, 1, 8, 8, gear, 4)
    s.rect("jacket", "front", 2, 1, 4, 2, gear_d, 2)  # 魔鬼氈面板
    for x in (0, 2, 4, 6):
        s.rect("jacket", "front", x, 5, 2, 3, gear_d, 3)
        s.px("jacket", "front", x, 5, rgb("3a3b3e"))
    s.rect("jacket", "front", 0, 9, 8, 1, gear_d, 2)
    s.px("jacket", "front", 3, 9, rgb("3e3f42")); s.px("jacket", "front", 4, 9, rgb("3e3f42"))
    s.rect("jacket", "back", 0, 1, 8, 9, gear, 4)
    s.rect("jacket", "back", 1, 2, 6, 6, gear_d, 3)  # 背包
    s.rect("jacket", "back", 2, 3, 4, 1, rgb("303134"), 2)
    s.rect("jacket", "right", 0, 1, 4, 9, gear_d, 3); s.rect("jacket", "left", 0, 1, 4, 9, gear_d, 3)
    s.px("jacket", "left", 1, 0, rgb("0e0e0e"))  # 無線電天線
    # 手臂：迷彩、手肘護墊、黑手套；左臂紅臂章（前、後、外側都看得到）
    for a in ("rarm", "larm"):
        s.camo(a, "all", camo)
        s.fill(a, SIDES, rgb("1a1b1d"), 3, (6, 6))
    s.hands(rgb("161618"))
    s.fill("lsleeve", SIDES, red, 6, (2, 3))
    # 腿：迷彩褲、黑護膝、大腿槍套、沾泥的棕靴
    for leg in ("rleg", "lleg"):
        s.camo(leg, "all", camo)
    s.kneepads(rgb("151618"))
    s.rect("rleg", "right", 1, 0, 3, 4, gear_d, 3)
    s.fill("rleg", SIDES, rgb("3a3328"), 8, (8, 8)); s.fill("lleg", SIDES, rgb("3a3328"), 8, (8, 8))
    s.boots(rgb("5c4a36"), sole=rgb("2e241a"))
    return s.save("enemy")


CHARS = [("白鴉", baiya), ("戰車", tank), ("狐狸", fox), ("情報官", officer), ("守夜人", nightwatch), ("敵軍", enemy)]


# ================================================================== 預覽：正面＋背面平面組合
def figure(img, slim, back=False):
    L = layout(slim)
    aw = 3 if slim else 4
    fig = Image.new("RGBA", (16, 32), (0, 0, 0, 0))
    f = "back" if back else "front"

    def paste(part, ov, dx, dy):
        for name in (part, ov):
            x, y, w, h = L[name][f]
            crop = img.crop((x, y, x + w, y + h))
            fig.alpha_composite(crop, (dx, dy))

    paste("head", "hat", 4, 0)
    paste("body", "jacket", 4, 8)
    ra, la = ("larm", "lsleeve"), ("rarm", "rsleeve")
    if not back:
        ra, la = ("rarm", "rsleeve"), ("larm", "lsleeve")
    paste(*ra, 4 - aw, 8)
    paste(*la, 12, 8)
    rl, ll = (("lleg", "lpants"), ("rleg", "rpants")) if back else (("rleg", "rpants"), ("lleg", "lpants"))
    paste(*rl, 4, 20)
    paste(*ll, 8, 20)
    return fig


def preview(skins):
    S = 10
    from PIL import ImageDraw
    W = len(skins) * (16 * 2 + 6) * S
    sheet = Image.new("RGBA", (W, 32 * S + 40), (236, 236, 232, 255))
    d = ImageDraw.Draw(sheet)
    for i, (name, img, slim) in enumerate(skins):
        x0 = i * (16 * 2 + 6) * S + 2 * S
        for k, back in enumerate((False, True)):
            fig = figure(img, slim, back).resize((16 * S, 32 * S), Image.NEAREST)
            sheet.alpha_composite(fig, (x0 + k * 17 * S, 30))
        try:
            from PIL import ImageFont
            font = ImageFont.truetype("C:/Windows/Fonts/msjh.ttc", 22)
        except OSError:
            font = None
        d.text((x0, 2), name, fill=(30, 30, 30, 255), font=font)
    PREVIEW.parent.mkdir(parents=True, exist_ok=True)
    sheet.save(PREVIEW)


if __name__ == "__main__":
    made = []
    for name, fn_ in CHARS:
        sk = fn_()
        made.append((name, sk.img, sk.slim))
        print("ok", name)
    preview(made)
    print("preview", PREVIEW)
