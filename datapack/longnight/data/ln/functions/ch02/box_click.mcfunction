# 由 tools/build_ch02.py 自動產生，請勿手動修改
data remove entity @s interaction
execute positioned 45 95 1254 if entity @e[tag=ln_enemy,distance=..6] run title @a actionbar {"text": "先清掉接線箱附近的敵人！", "color": "#FF6050", "font": "lnai:ui"}
execute positioned 45 95 1254 unless entity @e[tag=ln_enemy,distance=..6] if score #rep ln matches 0 run scoreboard players set #rep ln 1
