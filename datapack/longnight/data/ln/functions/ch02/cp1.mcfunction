# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players set @s ln_cp 1
execute if score #seg ln matches 0 run tp @e[tag=ln_ally] 43.5 95 1255.5
execute if score #seg ln matches 0 run scoreboard players set #seg ln 1
title @s actionbar {"text": "檢查點", "color": "#A0E0A0", "font": "lnai:ui"}
