"""產生角色語音（本機 Qwen3-TTS，免費、台詞不會送到網路）。

執行：.toolchain/tts-venv/Scripts/python.exe tools/make_voices.py [--only 角色] [--redo]

流程：
  1. 每個角色、每種語氣（normal 一般／shout 喊叫）用 VoiceDesign 依 levels/voices.json 的描述
     設計一段參考音檔 → voice/ref/<角色>_<語氣>.wav（已存在就沿用，聲音才會固定）
  2. 收集所有台詞：關卡對白、戰鬥喊話、過場字幕、voices.json 的 extra_lines
  3. 用 Base 模型照參考音檔念每一句 → 原聲版 voice.<id>.ogg 和無線電版 voice.<id>.radio.ogg
  4. 寫入 mod 資源 assets/lnai/sounds/voice/ 與 sounds.json
台詞編號 id = sha1(說話的人 + "|" + 去掉標點的台詞) 前 12 碼；客戶端用同一個算法找對應的語音。
"""
import argparse
import hashlib
import json
import re
from pathlib import Path

import numpy as np
import soundfile as sf
from scipy import signal

ROOT = Path(__file__).resolve().parent.parent
CFG = json.loads((ROOT / "levels/voices.json").read_text(encoding="utf-8"))
REF = ROOT / "voice/ref"
SND = ROOT / "mod/src/main/resources/assets/lnai/sounds/voice"
SOUNDS_JSON = ROOT / "mod/src/main/resources/assets/lnai/sounds.json"
CACHE = ROOT / "voice/lines.json"   # 已產生的台詞（id → 說話的人、台詞、語氣），避免重做
REF_TAKES = 6      # 參考音檔最多做幾次
LINE_TAKES = 4     # 每句台詞最多做幾次
GOOD = 0.85        # 語音辨識和原台詞的相似度達到這個值就算清楚（辨識本身也會把「凍」聽成「動」，所以不要求 1.0）


def clean(text):
    return "".join(c for c in text if c.isalnum())


def line_id(who, text):
    return hashlib.sha1(f"{who}|{clean(text)}".encode("utf-8")).hexdigest()[:12]


def spoken(text):
    """實際念出來的字：拿掉括號裡的舞台說明，套用 speak_replace（例如俄文改成中文音譯）"""
    t = re.sub(r"（[^）]*）|\([^)]*\)", "", text)
    for k, v in CFG.get("speak_replace", {}).items():
        t = t.replace(k, v)
    return t.strip()


def ref_text(c, style):
    """參考音檔念的句子：各語氣可以有自己的句子（ref_texts），沒有就用 ref_text"""
    return c.get("ref_texts", {}).get(style, c["ref_text"])


def style_of(who, text):
    o = CFG.get("style_override", {}).get(text)
    if o:
        return o
    return "shout" if ("！" in text or "!" in text) else "normal"


def collect():
    chars = CFG["characters"]
    out = {}

    def add(who, text):
        if who in chars and text.strip():
            out[line_id(who, text)] = {"who": who, "text": text.strip(), "style": style_of(who, text)}

    for name in ("ch01", "ch02", "ch05_trial"):          # 各章關卡對白與戰鬥喊話
        L = json.loads((ROOT / f"levels/{name}.json").read_text(encoding="utf-8"))
        for lines in L["dialogue"].values():
            for d in lines:
                add(d["who"], d["text"])
        for route, lines in L.get("callouts", {}).items():
            for t in lines:
                add(L["callout_speakers"][route], t)
    for f in sorted((ROOT / "levels/cutscenes").glob("*.json")):
        for s in json.loads(f.read_text(encoding="utf-8")).get("subtitles", []):
            add(s.get("who", ""), s.get("text", ""))
    for d in CFG.get("extra_lines", []):
        add(d["who"], d["text"])
    lobby = ROOT / "levels/lobby.json"          # 大廳小隊閒聊
    if lobby.exists():
        for conv in json.loads(lobby.read_text(encoding="utf-8")).get("chatter", []):
            for who, text in conv:
                add(who, text)
    return out


def _sfx(name, sr):
    """讀合成的對講機按鍵聲（tools/make_sfx.py 產生），轉成語音的取樣率"""
    f = ROOT / f"mod/src/main/resources/assets/lnai/sounds/sfx/{name}.ogg"
    if not f.exists():
        return None
    x, r = sf.read(str(f), always_2d=True)
    x = x.mean(axis=1)
    if r != sr:
        x = signal.resample_poly(x, sr, r)
    return x


def radio(wav, sr):
    """對講機效果：300～3400 Hz 帶通、輕微失真、底噪，前後加按鍵聲（radio_on／radio_off）"""
    b, a = signal.butter(4, [300 / (sr / 2), 3400 / (sr / 2)], btype="band")
    y = signal.lfilter(b, a, wav)
    y = np.tanh(y * 3.0) / np.tanh(3.0)
    rng = np.random.default_rng(7)
    y = y + rng.normal(0, 0.012, len(y))
    on, off = _sfx("radio_on", sr), _sfx("radio_off", sr)
    if on is None or off is None:
        on = rng.normal(0, 0.25, int(sr * 0.012))
        off = rng.normal(0, 0.18, int(sr * 0.02))
    hiss = rng.normal(0, 0.03, int(sr * 0.06))
    y = np.concatenate([on * 0.5, hiss, y, hiss, off * 0.5])
    return (y / max(1e-6, np.abs(y).max()) * 0.85).astype(np.float32)


def normalize(wav):
    wav = np.asarray(wav, dtype=np.float32)
    # 去掉頭尾靜音
    idx = np.where(np.abs(wav) > 0.01)[0]
    if len(idx):
        wav = wav[max(0, idx[0] - 800): idx[-1] + 2400]
    return wav / max(1e-6, np.abs(wav).max()) * 0.99   # 遊戲中語音比原先大 10%（過場在 Voice.java 用 0.91 抵銷）


def write_ogg(path, wav, sr):
    path.parent.mkdir(parents=True, exist_ok=True)
    sf.write(str(path), wav, sr, format="OGG", subtype="VORBIS")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--only", help="只處理這個角色")
    ap.add_argument("--redo", action="store_true", help="重做台詞（參考音檔不重做）")
    ap.add_argument("--refs-only", action="store_true", help="只做參考音檔（試聽聲音用）")
    ap.add_argument("--radio-only", action="store_true", help="只用現有的原聲重做無線電版（換按鍵聲時用，不需要 AI）")
    args = ap.parse_args()

    if args.radio_only:
        n = 0
        for f in sorted(SND.glob("*.ogg")):
            if f.name.endswith(".radio.ogg"):
                continue
            wav, sr = sf.read(str(f), dtype="float32")
            write_ogg(SND / f"{f.stem}.radio.ogg", radio(wav, sr), sr)
            n += 1
        print(f"重做無線電版 {n} 句")
        return

    import torch
    from qwen_tts import Qwen3TTSModel

    from check_voice import check
    from zhconv_win import to_simplified   # 繁體會被念成粵語腔：一律轉簡體再給 AI 念

    chars = CFG["characters"]
    accent = CFG.get("accent_en", "")
    REF.mkdir(parents=True, exist_ok=True)
    report = []

    # 1. 參考音檔：同樣的設定每次念出來差很多，做 REF_TAKES 次，用語音辨識挑咬字最清楚的
    need = [(w, s) for w, c in chars.items() for s in c["styles"]
            if (not args.only or w == args.only) and not (REF / f"{w}_{s}.wav").exists()]
    if need:
        vd = Qwen3TTSModel.from_pretrained("Qwen/Qwen3-TTS-12Hz-1.7B-VoiceDesign", device_map="cuda:0", dtype=torch.bfloat16)
        for w, s in need:
            c = chars[w]
            instruct = f"{c['voice_en']} {accent} Tone of this line: {c['styles_en'][s]}"
            best = None
            for k in range(REF_TAKES):
                wavs, sr = vd.generate_voice_design(text=to_simplified(ref_text(c, s)), language="Chinese", instruct=instruct)
                lang, p, txt, sim = check(wavs[0], sr, ref_text(c, s))
                score = sim if lang == "zh" else 0
                if best is None or score > best[0]:
                    best = (score, wavs[0], sr, txt)
                if score >= 0.95:
                    break
            sf.write(str(REF / f"{w}_{s}.wav"), normalize(best[1]), best[2])
            print(f"參考音檔：{w}_{s}　清晰度 {best[0]:.2f}　辨識：{best[3]}")
            report.append(f"參考 {w}_{s}\t{best[0]:.2f}\t{best[3]}")
        del vd
        torch.cuda.empty_cache()
    if args.refs_only:
        return

    # 2. 台詞
    lines = collect()
    done = json.loads(CACHE.read_text(encoding="utf-8")) if CACHE.exists() else {}
    todo = {i: d for i, d in lines.items()
            if (not args.only or d["who"] == args.only)
            and (args.redo or i not in done or not (SND / f"{i}.ogg").exists()
                 or done[i].get("style") != d["style"])}          # 語氣改了就重做
    print(f"台詞共 {len(lines)} 句，這次要產生 {len(todo)} 句")

    if todo:
        base = Qwen3TTSModel.from_pretrained("Qwen/Qwen3-TTS-12Hz-1.7B-Base", device_map="cuda:0", dtype=torch.bfloat16)
        prompts = {}
        for i, d in todo.items():
            key = (d["who"], d["style"] if d["style"] in chars[d["who"]]["styles"] else "normal")
            if key not in prompts:
                c = chars[key[0]]
                items = base.create_voice_clone_prompt(
                    ref_audio=str(REF / f"{key[0]}_{key[1]}.wav"), ref_text=to_simplified(ref_text(c, key[1])), x_vector_only_mode=False)
                if key[1] not in ("normal", "shout"):
                    # 新語氣：聲音特徵用這個角色 normal 參考音檔的，只借用語氣參考音檔的念法（不然換語氣像換了一個人）
                    nk = (key[0], "normal")
                    if nk not in prompts:
                        prompts[nk] = base.create_voice_clone_prompt(
                            ref_audio=str(REF / f"{key[0]}_normal.wav"), ref_text=to_simplified(ref_text(c, "normal")), x_vector_only_mode=False)
                    items[0].ref_spk_embedding = prompts[nk][0].ref_spk_embedding
                prompts[key] = items
            best = None
            for k in range(LINE_TAKES):
                wavs, sr = base.generate_voice_clone(text=to_simplified(spoken(d["text"])), language="Chinese", voice_clone_prompt=prompts[key])
                lang, p, txt, sim = check(wavs[0], sr, spoken(d["text"]))
                score = sim if lang == "zh" else 0
                if best is None or score > best[0]:
                    best = (score, wavs[0], sr, txt)
                if score >= GOOD:
                    break
            wav, sr = normalize(best[1]), best[2]
            write_ogg(SND / f"{i}.ogg", wav, sr)
            write_ogg(SND / f"{i}.radio.ogg", radio(wav, sr), sr)
            done[i] = dict(d, clarity=round(best[0], 2), heard=best[3])
            flag = "" if best[0] >= GOOD else "　⚠ 不夠清楚，請試聽"
            print(f"  {d['who']}（{d['style']}）{best[0]:.2f} {d['text']}{flag}")
            report.append(f"{d['who']}\t{best[0]:.2f}\t{d['text']}\t辨識：{best[3]}{flag}")
        CACHE.parent.mkdir(parents=True, exist_ok=True)
        CACHE.write_text(json.dumps(done, ensure_ascii=False, indent=1), encoding="utf-8")

    # 3. sounds.json（保留其他聲音設定，重寫 voice.* 這一段）
    sj = json.loads(SOUNDS_JSON.read_text(encoding="utf-8")) if SOUNDS_JSON.exists() else {}
    sj = {k: v for k, v in sj.items() if not k.startswith("voice.")}
    for i in sorted(done):
        if (SND / f"{i}.ogg").exists():
            sj[f"voice.{i}"] = {"category": "voice", "sounds": [{"name": f"lnai:voice/{i}", "stream": False}]}
            sj[f"voice.{i}.radio"] = {"category": "voice", "sounds": [{"name": f"lnai:voice/{i}.radio", "stream": False}]}
    SOUNDS_JSON.write_text(json.dumps(sj, ensure_ascii=False, indent=1), encoding="utf-8")
    print(f"sounds.json：{sum(1 for k in sj if k.startswith('voice.')) // 2} 句語音")
    if report:
        (ROOT / "voice/report.txt").write_text("\n".join(report) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
