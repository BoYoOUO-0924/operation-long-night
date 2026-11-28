# 由 tools/build_level.py 自動產生，請勿手動修改
lnhud music @a ch05_battle 40
scoreboard players set #stage ln 5
scoreboard players set #t ln 0
kill @e[tag=ln_tech]
kill @e[tag=ln_mortar]
kill @e[tag=ln_genhint]
effect clear @a slowness
effect clear @a mining_fatigue
lnhud tint @a 00000000 20
scoreboard players operation #budget ln = #cpbud ln
scoreboard players set #evgen ln 2
scoreboard players set #final ln 0
scoreboard players set #tp ln 0
scoreboard players set #mort ln 0
scoreboard players set #mg ln 0
scoreboard players set #dt ln 300
scoreboard players set #pulse ln 0
setblock 112 145 982 lever[face=floor,facing=north,powered=true]
tellraw @a {"text": "[長夜] 從檢查點重新開始。", "color": "gray", "font": "lnai:ui"}
