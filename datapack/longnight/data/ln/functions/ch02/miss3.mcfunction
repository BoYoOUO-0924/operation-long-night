# 由 tools/build_ch02.py 自動產生，請勿手動修改
particle minecraft:end_rod 43.9 162.0 1424.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 47.7 158.7 1423.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 51.5 155.3 1423.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 55.3 152.0 1422.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 59.1 148.7 1422.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 63.0 145.3 1421.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 66.8 142.0 1421.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 70.6 138.7 1420.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 74.4 135.3 1420.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 78.2 132.0 1419.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 82.1 128.7 1419.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 85.9 125.3 1418.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 89.7 122.0 1418.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 93.5 118.7 1417.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 97.4 115.3 1417.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 101.2 112.0 1416.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 105.0 108.7 1416.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 108.8 105.3 1415.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 112.6 102.0 1415.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 116.5 98.7 1414.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 120.3 95.3 1414.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 124.1 92.0 1413.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 127.9 88.7 1413.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 131.7 85.3 1412.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 135.6 82.0 1412.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 139.4 78.7 1411.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 143.2 75.3 1411.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 147.0 72.0 1411.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 150.9 68.7 1410.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 154.7 65.3 1410.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 158.5 62.0 1409.5 0.1 0.1 0.1 0 2 force @a
summon block_display 43.85 162 1424.02 {Tags:["ln","c2_shot"],Rotation:[-97.2f,40.9f],view_range:16f,brightness:{sky:15,block:15},block_state:{Name:"minecraft:light_blue_stained_glass"},Glowing:1b,glow_color_override:6737151,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.9f,-0.9f,0f],scale:[1.8f,1.8f,152.8f]}}
summon block_display 43.85 162 1424.02 {Tags:["ln","c2_shot"],Rotation:[-97.2f,40.9f],view_range:16f,brightness:{sky:15,block:15},block_state:{Name:"minecraft:sea_lantern"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.35f,-0.35f,0f],scale:[0.7f,0.7f,152.8f]}}
schedule function ln:ch02/beam_off 8t replace
particle minecraft:cloud 158.5 66 1409.5 1.5 6 1.5 0.05 160 force @a
particle minecraft:splash 158.5 64 1409.5 3 3 3 0 600 force @a
particle minecraft:explosion 158.5 63 1409.5 2 1 2 0 4 force @a
playsound minecraft:entity.generic.splash master @a 158.5 62 1409.5 14 0.5
playsound lnai:sfx.boom master @a 158.5 62 1409.5 10 0.7
scoreboard players add #esc ln 1
scoreboard players set #ek3 ln 1
execute if score #esc ln matches 1 run function ln:ch02/evdlg/evt_blind1
execute if score #esc ln matches 2.. run function ln:ch02/evdlg/evt_blind
