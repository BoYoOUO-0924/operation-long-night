# 由 tools/build_ch02.py 自動產生，請勿手動修改
execute as @e[tag=c2_gun] at @s run tp @s ~ ~ ~ -83.2 0
particle minecraft:end_rod 44.1 162.0 1439.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 49.1 158.4 1439.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 54.1 154.7 1440.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 59.0 151.1 1440.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 64.0 147.5 1441.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 69.0 143.9 1442.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 74.0 140.2 1442.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 79.0 136.6 1443.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 83.9 133.0 1444.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 88.9 129.3 1444.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 93.9 125.7 1445.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 98.9 122.1 1445.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 103.8 118.4 1446.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 108.8 114.8 1447.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 113.8 111.2 1447.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 118.8 107.6 1448.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 123.7 103.9 1448.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 128.7 100.3 1449.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 133.7 96.7 1450.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 138.7 93.0 1450.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 143.7 89.4 1451.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 148.6 85.8 1451.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 153.6 82.1 1452.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 158.6 78.5 1453.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 163.6 74.9 1453.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 168.5 71.3 1454.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 173.5 67.6 1454.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 178.5 64.0 1455.5 0.1 0.1 0.1 0 2 force @a
summon block_display 44.11 162 1439.1 {Tags:["ln","c2_shot"],Rotation:[-83.0f,35.9f],view_range:16f,brightness:{sky:15,block:15},block_state:{Name:"minecraft:light_blue_stained_glass"},Glowing:1b,glow_color_override:6737151,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.9f,-0.9f,0f],scale:[1.8f,1.8f,167.1f]}}
summon block_display 44.11 162 1439.1 {Tags:["ln","c2_shot"],Rotation:[-83.0f,35.9f],view_range:16f,brightness:{sky:15,block:15},block_state:{Name:"minecraft:sea_lantern"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.35f,-0.35f,0f],scale:[0.7f,0.7f,167.1f]}}
schedule function ln:ch02/beam_off 8t replace
particle minecraft:explosion_emitter 178.5 64 1455.5 1 1 1 0 2 force @a
particle minecraft:large_smoke 178.5 64 1455.5 1.5 1.5 1.5 0.05 40 force @a
particle minecraft:lava 178.5 64 1455.5 1 1 1 0 20 force @a
playsound lnai:sfx.boom master @a 178.5 64 1455.5 16 0.9
playsound minecraft:entity.generic.explode master @a 178.5 64 1455.5 11.2 0.7
particle minecraft:flash 44.1 162.0 1439.1 0 0 0 0 1 force @a
execute as @a at @s run playsound minecraft:entity.warden.sonic_boom master @s ~ ~ ~ 2 0.5
scoreboard players set #sk4 ln 1
lnhud tint @a 50FFFFFF 20 flash
