# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players add #rep ln 1
scoreboard players operation #rp ln = #rep ln
scoreboard players set #k ln 100
scoreboard players operation #rp ln *= #k ln
scoreboard players set #k ln 80
scoreboard players operation #rp ln /= #k ln
title @a actionbar {"text": "", "font": "lnai:ui", "extra": [{"text": "修理接線箱  ", "color": "#7FD8FF"}, {"score": {"name": "#rp", "objective": "ln"}, "color": "white"}, {"text": "%", "color": "white"}]}
particle minecraft:electric_spark 45.5 96 1254.5 0.3 0.3 0.3 0.1 2 force @a
execute positioned 45.5 95 1254.5 unless entity @a[gamemode=adventure,distance=..3] run function ln:ch02/repair_stop
execute positioned 45 95 1254 if entity @e[tag=ln_enemy,distance=..6] run function ln:ch02/repair_stop
execute if score #rep ln matches 80.. run function ln:ch02/fixed
