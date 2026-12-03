# 由 tools/build_ch02.py 自動產生，請勿手動修改
execute as @e[tag=c2_gun] at @s run tp @s ~ ~ ~ -98.7 0
particle minecraft:end_rod 43.9 162.0 1424.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 48.6 158.2 1423.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 53.4 154.5 1422.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 58.2 150.7 1421.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 63.0 146.9 1421.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 67.8 143.2 1420.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 72.6 139.4 1419.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 77.4 135.6 1419.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 82.2 131.8 1418.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 87.0 128.1 1417.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 91.8 124.3 1416.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 96.6 120.5 1416.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 101.4 116.8 1415.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 106.2 113.0 1414.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 111.0 109.2 1414.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 115.8 105.5 1413.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 120.6 101.7 1412.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 125.4 97.9 1411.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 130.1 94.2 1411.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 134.9 90.4 1410.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 139.7 86.6 1409.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 144.5 82.8 1409.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 149.3 79.1 1408.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 154.1 75.3 1407.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 158.9 71.5 1406.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 163.7 67.8 1406.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 168.5 64.0 1405.5 0.1 0.1 0.1 0 2 force @a
summon block_display 43.85 162 1424.02 {Tags:["ln","c2_shot"],Rotation:[-98.5f,37.9f],view_range:16f,brightness:{sky:15,block:15},block_state:{Name:"minecraft:light_blue_stained_glass"},Glowing:1b,glow_color_override:6737151,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.9f,-0.9f,0f],scale:[1.8f,1.8f,159.6f]}}
summon block_display 43.85 162 1424.02 {Tags:["ln","c2_shot"],Rotation:[-98.5f,37.9f],view_range:16f,brightness:{sky:15,block:15},block_state:{Name:"minecraft:sea_lantern"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.35f,-0.35f,0f],scale:[0.7f,0.7f,159.6f]}}
schedule function ln:ch02/beam_off 8t replace
particle minecraft:explosion_emitter 168.5 64 1405.5 1 1 1 0 2 force @a
particle minecraft:large_smoke 168.5 64 1405.5 1.5 1.5 1.5 0.05 40 force @a
particle minecraft:lava 168.5 64 1405.5 1 1 1 0 20 force @a
playsound lnai:sfx.boom master @a 168.5 64 1405.5 14 0.9
playsound minecraft:entity.generic.explode master @a 168.5 64 1405.5 9.8 0.7
particle minecraft:flash 43.9 162.0 1424.0 0 0 0 0 1 force @a
execute as @a at @s run playsound minecraft:entity.warden.sonic_boom master @s ~ ~ ~ 2 0.7
scoreboard players set #sk3 ln 1
