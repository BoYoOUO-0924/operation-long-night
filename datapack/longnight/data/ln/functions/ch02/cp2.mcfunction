# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players set @s ln_cp 2
execute if score #seg ln matches 1 run tp @e[tag=ln_ally] 44.5 79 1292.5
execute if score #seg ln matches 1 run scoreboard players set #seg ln 2
title @s actionbar {"text": "檢查點", "color": "#A0E0A0", "font": "lnai:ui"}
