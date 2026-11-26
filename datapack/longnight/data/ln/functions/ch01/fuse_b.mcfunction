# 由 tools/build_ch01.py 自動產生，請勿手動修改
scoreboard players remove #fb ln 1
scoreboard players operation #fs ln = #fb ln
scoreboard players operation #fs ln /= #c20 ln
scoreboard players operation #fm ln = #fb ln
scoreboard players operation #fm ln %= #c20 ln
execute positioned 22 127 1324 if entity @e[tag=ln_enemy,distance=..2.5] run scoreboard players add #db ln 1
execute positioned 22 127 1324 unless entity @e[tag=ln_enemy,distance=..2.5] run scoreboard players set #db ln 0
execute if score #db ln matches 1 if score #dw ln matches 0 run function ln:ch01/defuse_warn
execute if score #db ln matches 1.. run particle minecraft:electric_spark 22.5 128.2 1324.5 0.3 0.3 0.3 0.1 3 force @a
execute if score #db ln matches 1.. if score #fm ln matches 0 run playsound minecraft:block.note_block.bass master @a 22 127 1324 2 0.5
execute if score #db ln matches 1.. if score #fm ln matches 0 positioned 22 127 1324 run title @a[distance=..64] actionbar {"text": "⚠ 敵人正在拆除中央雷達的 C4！", "color": "#FF5050", "font": "lnai:ui"}
execute if score #db ln matches 0 if score #fm ln matches 0 run playsound minecraft:block.note_block.bit master @a 22 127 1324 2 1.9
execute if score #db ln matches 0 if score #fm ln matches 0 positioned 22 127 1324 run title @a[distance=..48] actionbar {"text": "", "font": "lnai:ui", "extra": [{"text": "中央雷達  C4 引爆倒數 ", "color": "#F0A040"}, {"score": {"name": "#fs", "objective": "ln"}, "color": "white"}, {"text": " 秒", "color": "#F0A040"}]}
particle minecraft:dust 1 0 0 1.2 22.5 128.2 1324.5 0.1 0.1 0.1 0 2 force @a
scoreboard players operation #fk ln = #fb ln
scoreboard players set #k ln 160
scoreboard players operation #fk ln %= #k ln
execute if score #fk ln matches 0 unless entity @e[tag=c1_sapper] run function ln:ch01/sapper_b
execute if score #db ln matches 60.. run function ln:ch01/defuse_b
execute if score #fb ln matches ..0 run function ln:ch01/boom_b
