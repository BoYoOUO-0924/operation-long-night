# 由 tools/build_ch02.py 自動產生，請勿手動修改
execute as @e[tag=c2_gun] at @s run tp @s ~ ~ ~ -113.9 0
particle minecraft:end_rod 39.7 162.0 1409.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 44.4 158.6 1407.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 49.1 155.2 1405.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 53.8 151.9 1403.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 58.4 148.5 1401.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 63.1 145.1 1399.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 67.8 141.7 1397.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 72.5 138.3 1395.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 77.2 135.0 1393.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 81.9 131.6 1391.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 86.5 128.2 1389.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 91.2 124.8 1387.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 95.9 121.4 1385.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 100.6 118.1 1383.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 105.3 114.7 1381.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 109.9 111.3 1379.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 114.6 107.9 1377.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 119.3 104.6 1375.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 124.0 101.2 1373.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 128.7 97.8 1371.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 133.4 94.4 1368.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 138.0 91.0 1366.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 142.7 87.7 1364.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 147.4 84.3 1362.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 152.1 80.9 1360.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 156.8 77.5 1358.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 161.5 74.1 1356.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 166.1 70.8 1354.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 170.8 67.4 1352.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 175.5 64.0 1350.5 0.1 0.1 0.1 0 2 force @a
summon block_display 39.71 162 1409.85 {Tags:["ln","c2_shot"],Rotation:[-113.6f,33.5f],view_range:16f,brightness:{sky:15,block:15},block_state:{Name:"minecraft:light_blue_stained_glass"},Glowing:1b,glow_color_override:6737151,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.9f,-0.9f,0f],scale:[1.8f,1.8f,177.7f]}}
summon block_display 39.71 162 1409.85 {Tags:["ln","c2_shot"],Rotation:[-113.6f,33.5f],view_range:16f,brightness:{sky:15,block:15},block_state:{Name:"minecraft:sea_lantern"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.35f,-0.35f,0f],scale:[0.7f,0.7f,177.7f]}}
schedule function ln:ch02/beam_off 8t replace
particle minecraft:explosion_emitter 175.5 64 1350.5 1 1 1 0 2 force @a
particle minecraft:large_smoke 175.5 64 1350.5 1.5 1.5 1.5 0.05 40 force @a
particle minecraft:lava 175.5 64 1350.5 1 1 1 0 20 force @a
playsound lnai:sfx.boom master @a 175.5 64 1350.5 14 0.9
playsound minecraft:entity.generic.explode master @a 175.5 64 1350.5 9.8 0.7
particle minecraft:flash 39.7 162.0 1409.8 0 0 0 0 1 force @a
execute as @a at @s run playsound minecraft:entity.warden.sonic_boom master @s ~ ~ ~ 2 0.7
scoreboard players set #sk2 ln 1
