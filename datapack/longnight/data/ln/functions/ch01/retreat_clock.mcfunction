# 由 tools/build_ch01.py 自動產生，請勿手動修改
scoreboard players remove #tr ln 1
execute store result bossbar ln:obj value run scoreboard players get #tr ln
scoreboard players operation #ss ln = #tr ln
scoreboard players operation #ss ln /= #c20 ln
scoreboard players operation #mm ln = #ss ln
scoreboard players set #k ln 60
scoreboard players operation #mm ln /= #k ln
scoreboard players operation #ss ln %= #k ln
execute if score #ss ln matches 10.. run bossbar set ln:obj name {"text": "", "font": "lnai:ui", "extra": [{"text": "山體崩塌倒數  ", "color": "red"}, {"score": {"name": "#mm", "objective": "ln"}, "color": "white"}, {"text": ":", "color": "white"}, {"score": {"name": "#ss", "objective": "ln"}, "color": "white"}, {"text": "　撤到北邊觀測站", "color": "red"}]}
execute if score #ss ln matches ..9 run bossbar set ln:obj name {"text": "", "font": "lnai:ui", "extra": [{"text": "山體崩塌倒數  ", "color": "red"}, {"score": {"name": "#mm", "objective": "ln"}, "color": "white"}, {"text": ":0", "color": "white"}, {"score": {"name": "#ss", "objective": "ln"}, "color": "white"}, {"text": "　撤到北邊觀測站", "color": "red"}]}
execute if score #c30 ln matches 0 if score #tr ln matches ..600 run function ln:ch01/collapse_30
execute if score #tr ln matches ..0 run function ln:ch01/retreat_fail
