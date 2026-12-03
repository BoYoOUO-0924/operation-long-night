# 由 tools/build_ch02.py 自動產生，請勿手動修改
particle minecraft:end_rod 39.7 162.0 1409.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 43.6 159.2 1408.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 47.5 156.4 1406.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 51.4 153.6 1404.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 55.2 150.8 1403.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 59.1 148.0 1401.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 63.0 145.2 1399.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 66.9 142.4 1398.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 70.8 139.6 1396.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 74.6 136.8 1394.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 78.5 134.0 1392.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 82.4 131.2 1391.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 86.3 128.4 1389.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 90.1 125.6 1387.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 94.0 122.8 1386.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 97.9 120.0 1384.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 101.8 117.2 1382.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 105.7 114.4 1381.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 109.5 111.6 1379.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 113.4 108.8 1377.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 117.3 106.0 1375.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 121.2 103.2 1374.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 125.1 100.4 1372.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 128.9 97.6 1370.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 132.8 94.8 1369.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 136.7 92.0 1367.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 140.6 89.2 1365.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 144.5 86.4 1364.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 148.3 83.6 1362.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 152.2 80.8 1360.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 156.1 78.0 1359.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 160.0 75.2 1357.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 163.9 72.4 1355.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 167.7 69.6 1353.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 171.6 66.8 1352.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 175.5 64.0 1350.5 0.1 0.1 0.1 0 2 force @a
summon block_display 39.71 162 1409.85 {Tags:["ln","c2_shot"],Rotation:[-113.6f,33.5f],view_range:16f,brightness:{sky:15,block:15},block_state:{Name:"minecraft:light_blue_stained_glass"},Glowing:1b,glow_color_override:6737151,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.9f,-0.9f,0f],scale:[1.8f,1.8f,177.7f]}}
summon block_display 39.71 162 1409.85 {Tags:["ln","c2_shot"],Rotation:[-113.6f,33.5f],view_range:16f,brightness:{sky:15,block:15},block_state:{Name:"minecraft:sea_lantern"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.35f,-0.35f,0f],scale:[0.7f,0.7f,177.7f]}}
schedule function ln:ch02/beam_off 8t replace
particle minecraft:explosion_emitter 175.5 64 1350.5 1 1 1 0 2 force @a
particle minecraft:large_smoke 175.5 64 1350.5 1.5 1.5 1.5 0.05 40 force @a
particle minecraft:lava 175.5 64 1350.5 1 1 1 0 20 force @a
playsound lnai:sfx.boom master @a 175.5 64 1350.5 14 0.9
playsound minecraft:entity.generic.explode master @a 175.5 64 1350.5 9.8 0.7
particle minecraft:flash 175.5 64 1350.5 0 0 0 0 1 force @a
scoreboard players set #sk2 ln 1
function ln:ch02/evdlg/evt_hit2
