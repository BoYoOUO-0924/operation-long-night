# 由 tools/build_ch02.py 自動產生，請勿手動修改
execute if score @s ln_cp matches 0 run tp @s 26.5 111 1266.5
execute if score @s ln_cp matches 1 run tp @s 43.5 95 1255.5
execute if score @s ln_cp matches 2 run tp @s 44.5 79 1292.5
damage @s 4 minecraft:explosion
effect give @s blindness 2 0 true
effect give @s slowness 2 1 true
title @s actionbar {"text": "被打中了！退回檢查點", "color": "#FF8080", "font": "lnai:ui"}
execute positioned 0 0 0 run function ln:build/ch02_path
execute if score #fox ln matches 1 run fill 42 86 1274 43 90 1274 barrier replace air
execute if score @s ln_cp matches 0 if score #ai ln matches 1.. run function ln:ch02/aim_back0
execute if score @s ln_cp matches 1 if score #ai ln matches 18.. run function ln:ch02/aim_back1
execute if score @s ln_cp matches 2 if score #ai ln matches 52.. run function ln:ch02/aim_back2
scoreboard players set #hold ln 60
