# 由 tools/build_ch02.py 自動產生，請勿手動修改
execute as @e[tag=c2_gun] at @s run tp @s ~ ~ ~ -126.9 0
particle minecraft:end_rod 33.3 162.0 1398.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 37.5 158.8 1395.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 41.8 155.7 1392.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 46.1 152.5 1389.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 50.3 149.4 1386.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 54.6 146.2 1383.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 58.9 143.0 1379.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 63.1 139.9 1376.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 67.4 136.7 1373.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 71.7 133.5 1370.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 75.9 130.4 1367.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 80.2 127.2 1364.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 84.5 124.1 1360.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 88.7 120.9 1357.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 93.0 117.7 1354.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 97.3 114.6 1351.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 101.5 111.4 1348.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 105.8 108.3 1344.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 110.1 105.1 1341.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 114.3 101.9 1338.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 118.6 98.8 1335.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 122.8 95.6 1332.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 127.1 92.5 1329.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 131.4 89.3 1325.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 135.6 86.1 1322.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 139.9 83.0 1319.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 144.2 79.8 1316.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 148.4 76.6 1313.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 152.7 73.5 1310.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 157.0 70.3 1306.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 161.2 67.2 1303.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 165.5 64.0 1300.5 0.1 0.1 0.1 0 2 force @a
summon block_display 33.28 162 1398.88 {Tags:["ln","c2_shot"],Rotation:[-126.7f,30.7f],view_range:16f,brightness:{sky:15,block:15},block_state:{Name:"minecraft:light_blue_stained_glass"},Glowing:1b,glow_color_override:6737151,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.9f,-0.9f,0f],scale:[1.8f,1.8f,191.7f]}}
summon block_display 33.28 162 1398.88 {Tags:["ln","c2_shot"],Rotation:[-126.7f,30.7f],view_range:16f,brightness:{sky:15,block:15},block_state:{Name:"minecraft:sea_lantern"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.35f,-0.35f,0f],scale:[0.7f,0.7f,191.7f]}}
schedule function ln:ch02/beam_off 8t replace
particle minecraft:explosion_emitter 165.5 64 1300.5 1 1 1 0 2 force @a
particle minecraft:large_smoke 165.5 64 1300.5 1.5 1.5 1.5 0.05 40 force @a
particle minecraft:lava 165.5 64 1300.5 1 1 1 0 20 force @a
playsound lnai:sfx.boom master @a 165.5 64 1300.5 14 0.9
playsound minecraft:entity.generic.explode master @a 165.5 64 1300.5 9.8 0.7
particle minecraft:flash 33.3 162.0 1398.9 0 0 0 0 1 force @a
execute as @a at @s run playsound minecraft:entity.warden.sonic_boom master @s ~ ~ ~ 2 0.7
scoreboard players set #sk1 ln 1
