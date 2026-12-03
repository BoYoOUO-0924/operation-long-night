# 由 tools/build_ch02.py 自動產生，請勿手動修改
particle minecraft:end_rod 39.7 162.0 1409.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 43.5 159.0 1408.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 47.3 155.9 1406.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 51.1 152.9 1404.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 55.0 149.9 1403.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 58.8 146.8 1401.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 62.6 143.8 1399.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 66.4 140.8 1398.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 70.2 137.8 1396.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 74.0 134.7 1394.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 77.8 131.7 1393.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 81.6 128.7 1391.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 85.5 125.6 1389.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 89.3 122.6 1388.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 93.1 119.6 1386.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 96.9 116.5 1384.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 100.7 113.5 1383.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 104.5 110.5 1381.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 108.3 107.5 1379.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 112.1 104.4 1378.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 115.9 101.4 1376.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 119.8 98.4 1374.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 123.6 95.3 1372.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 127.4 92.3 1371.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 131.2 89.3 1369.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 135.0 86.2 1367.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 138.8 83.2 1366.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 142.6 80.2 1364.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 146.4 77.2 1362.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 150.3 74.1 1361.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 154.1 71.1 1359.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 157.9 68.1 1357.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 161.7 65.0 1356.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 165.5 62.0 1354.5 0.1 0.1 0.1 0 2 force @a
summon block_display 39.71 162 1409.85 {Tags:["ln","c2_shot"],Rotation:[-113.7f,36.0f],view_range:16f,brightness:{sky:15,block:15},block_state:{Name:"minecraft:light_blue_stained_glass"},Glowing:1b,glow_color_override:6737151,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.9f,-0.9f,0f],scale:[1.8f,1.8f,170.0f]}}
summon block_display 39.71 162 1409.85 {Tags:["ln","c2_shot"],Rotation:[-113.7f,36.0f],view_range:16f,brightness:{sky:15,block:15},block_state:{Name:"minecraft:sea_lantern"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.35f,-0.35f,0f],scale:[0.7f,0.7f,170.0f]}}
schedule function ln:ch02/beam_off 8t replace
particle minecraft:cloud 165.5 66 1354.5 1.5 6 1.5 0.05 160 force @a
particle minecraft:splash 165.5 64 1354.5 3 3 3 0 600 force @a
particle minecraft:explosion 165.5 63 1354.5 2 1 2 0 4 force @a
playsound minecraft:entity.generic.splash master @a 165.5 62 1354.5 14 0.5
playsound lnai:sfx.boom master @a 165.5 62 1354.5 10 0.7
scoreboard players add #esc ln 1
scoreboard players set #ek2 ln 1
execute if score #esc ln matches 1 run function ln:ch02/evdlg/evt_blind1
execute if score #esc ln matches 2.. run function ln:ch02/evdlg/evt_blind
