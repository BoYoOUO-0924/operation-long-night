# 由 tools/build_ch02.py 自動產生，請勿手動修改
particle minecraft:end_rod 33.3 162.0 1398.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 36.8 159.4 1396.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 40.2 156.8 1393.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 43.7 154.3 1391.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 47.2 151.7 1388.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 50.7 149.1 1385.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 54.2 146.5 1383.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 57.6 143.9 1380.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 61.1 141.4 1378.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 64.6 138.8 1375.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 68.1 136.2 1373.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 71.6 133.6 1370.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 75.0 131.1 1367.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 78.5 128.5 1365.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 82.0 125.9 1362.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 85.5 123.3 1360.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 89.0 120.7 1357.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 92.4 118.2 1354.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 95.9 115.6 1352.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 99.4 113.0 1349.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 102.9 110.4 1347.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 106.4 107.8 1344.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 109.8 105.3 1341.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 113.3 102.7 1339.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 116.8 100.1 1336.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 120.3 97.5 1334.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 123.7 94.9 1331.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 127.2 92.4 1329.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 130.7 89.8 1326.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 134.2 87.2 1323.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 137.7 84.6 1321.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 141.1 82.1 1318.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 144.6 79.5 1316.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 148.1 76.9 1313.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 151.6 74.3 1310.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 155.1 71.7 1308.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 158.5 69.2 1305.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 162.0 66.6 1303.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 165.5 64.0 1300.5 0.1 0.1 0.1 0 2 force @a
summon block_display 33.28 162 1398.88 {Tags:["ln","c2_shot"],Rotation:[-126.7f,30.7f],view_range:16f,brightness:{sky:15,block:15},block_state:{Name:"minecraft:light_blue_stained_glass"},Glowing:1b,glow_color_override:6737151,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.9f,-0.9f,0f],scale:[1.8f,1.8f,191.7f]}}
summon block_display 33.28 162 1398.88 {Tags:["ln","c2_shot"],Rotation:[-126.7f,30.7f],view_range:16f,brightness:{sky:15,block:15},block_state:{Name:"minecraft:sea_lantern"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.35f,-0.35f,0f],scale:[0.7f,0.7f,191.7f]}}
schedule function ln:ch02/beam_off 8t replace
particle minecraft:explosion_emitter 165.5 64 1300.5 1 1 1 0 2 force @a
particle minecraft:large_smoke 165.5 64 1300.5 1.5 1.5 1.5 0.05 40 force @a
particle minecraft:lava 165.5 64 1300.5 1 1 1 0 20 force @a
playsound lnai:sfx.boom master @a 165.5 64 1300.5 14 0.9
playsound minecraft:entity.generic.explode master @a 165.5 64 1300.5 9.8 0.7
particle minecraft:flash 165.5 64 1300.5 0 0 0 0 1 force @a
scoreboard players set #sk1 ln 1
function ln:ch02/evdlg/evt_hit1
