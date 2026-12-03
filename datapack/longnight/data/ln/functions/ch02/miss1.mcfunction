# 由 tools/build_ch02.py 自動產生，請勿手動修改
particle minecraft:end_rod 33.3 162.0 1398.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 36.7 159.2 1396.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 40.1 156.4 1393.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 43.5 153.7 1391.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 46.9 150.9 1388.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 50.3 148.1 1385.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 53.7 145.3 1383.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 57.0 142.6 1380.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 60.4 139.8 1377.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 63.8 137.0 1375.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 67.2 134.2 1372.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 70.6 131.4 1370.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 74.0 128.7 1367.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 77.4 125.9 1364.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 80.8 123.1 1362.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 84.2 120.3 1359.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 87.6 117.6 1356.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 91.0 114.8 1354.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 94.4 112.0 1351.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 97.8 109.2 1349.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 101.2 106.4 1346.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 104.6 103.7 1343.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 108.0 100.9 1341.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 111.4 98.1 1338.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 114.8 95.3 1336.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 118.2 92.6 1333.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 121.6 89.8 1330.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 124.9 87.0 1328.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 128.3 84.2 1325.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 131.7 81.4 1322.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 135.1 78.7 1320.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 138.5 75.9 1317.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 141.9 73.1 1315.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 145.3 70.3 1312.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 148.7 67.6 1309.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 152.1 64.8 1307.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 155.5 62.0 1304.5 0.1 0.1 0.1 0 2 force @a
summon block_display 33.28 162 1398.88 {Tags:["ln","c2_shot"],Rotation:[-127.7f,32.9f],view_range:16f,brightness:{sky:15,block:15},block_state:{Name:"minecraft:light_blue_stained_glass"},Glowing:1b,glow_color_override:6737151,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.9f,-0.9f,0f],scale:[1.8f,1.8f,184.0f]}}
summon block_display 33.28 162 1398.88 {Tags:["ln","c2_shot"],Rotation:[-127.7f,32.9f],view_range:16f,brightness:{sky:15,block:15},block_state:{Name:"minecraft:sea_lantern"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.35f,-0.35f,0f],scale:[0.7f,0.7f,184.0f]}}
schedule function ln:ch02/beam_off 8t replace
particle minecraft:cloud 155.5 66 1304.5 1.5 6 1.5 0.05 160 force @a
particle minecraft:splash 155.5 64 1304.5 3 3 3 0 600 force @a
particle minecraft:explosion 155.5 63 1304.5 2 1 2 0 4 force @a
playsound minecraft:entity.generic.splash master @a 155.5 62 1304.5 14 0.5
playsound lnai:sfx.boom master @a 155.5 62 1304.5 10 0.7
scoreboard players add #esc ln 1
scoreboard players set #ek1 ln 1
function ln:ch02/evdlg/evt_blind1
