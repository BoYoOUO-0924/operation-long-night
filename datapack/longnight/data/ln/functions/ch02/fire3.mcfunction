# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players set #ph ln 3
scoreboard players set #pt ln 0
lnhud waypoint @a 21.5 116 1267.5
execute as @e[tag=c2_glow] run data merge entity @s {block_state:{Name:"minecraft:light_blue_stained_glass"}}
particle minecraft:flash 43.9 162.0 1424.0 0 0 0 0 1 force @a
execute as @a at @s run playsound minecraft:entity.warden.sonic_boom master @s ~ ~ ~ 2 0.6
lnhud tint @a 60C0E0FF 10 flash
execute if score #blinded ln matches 1 run function ln:ch02/miss3
execute if score #blinded ln matches 0 run function ln:ch02/hit3
scoreboard players add #lvl ln 1
execute if score #lvl ln matches 1 run schedule function ln:ch02/after1 60t replace
execute if score #lvl ln matches 2 run schedule function ln:ch02/after2 60t replace
bossbar set ln:obj max 700
bossbar set ln:obj name {"text": "目標：守住屋頂的探照燈，等它下一次充能", "font": "lnai:ui"}
bossbar set ln:obj color blue
