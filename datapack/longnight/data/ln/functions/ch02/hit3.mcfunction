# 由 tools/build_ch02.py 自動產生，請勿手動修改
particle minecraft:end_rod 43.9 162.0 1424.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 47.9 158.8 1423.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 51.9 155.7 1422.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 55.9 152.5 1422.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 59.9 149.4 1421.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 64.0 146.2 1421.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 68.0 143.0 1420.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 72.0 139.9 1419.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 76.0 136.7 1419.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 80.0 133.5 1418.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 84.1 130.4 1418.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 88.1 127.2 1417.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 92.1 124.1 1416.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 96.1 120.9 1416.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 100.1 117.7 1415.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 104.2 114.6 1415.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 108.2 111.4 1414.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 112.2 108.3 1413.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 116.2 105.1 1413.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 120.2 101.9 1412.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 124.3 98.8 1412.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 128.3 95.6 1411.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 132.3 92.5 1410.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 136.3 89.3 1410.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 140.4 86.1 1409.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 144.4 83.0 1409.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 148.4 79.8 1408.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 152.4 76.6 1407.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 156.4 73.5 1407.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 160.5 70.3 1406.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 164.5 67.2 1406.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 168.5 64.0 1405.5 0.1 0.1 0.1 0 2 force @a
summon block_display 43.85 162 1424.02 {Tags:["ln","c2_shot"],Rotation:[-98.5f,37.9f],view_range:16f,brightness:{sky:15,block:15},block_state:{Name:"minecraft:light_blue_stained_glass"},Glowing:1b,glow_color_override:6737151,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.9f,-0.9f,0f],scale:[1.8f,1.8f,159.6f]}}
summon block_display 43.85 162 1424.02 {Tags:["ln","c2_shot"],Rotation:[-98.5f,37.9f],view_range:16f,brightness:{sky:15,block:15},block_state:{Name:"minecraft:sea_lantern"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.35f,-0.35f,0f],scale:[0.7f,0.7f,159.6f]}}
schedule function ln:ch02/beam_off 8t replace
particle minecraft:explosion_emitter 168.5 64 1405.5 1 1 1 0 2 force @a
particle minecraft:large_smoke 168.5 64 1405.5 1.5 1.5 1.5 0.05 40 force @a
particle minecraft:lava 168.5 64 1405.5 1 1 1 0 20 force @a
playsound lnai:sfx.boom master @a 168.5 64 1405.5 14 0.9
playsound minecraft:entity.generic.explode master @a 168.5 64 1405.5 9.8 0.7
particle minecraft:flash 168.5 64 1405.5 0 0 0 0 1 force @a
scoreboard players set #sk3 ln 1
function ln:ch02/evdlg/evt_hit3
