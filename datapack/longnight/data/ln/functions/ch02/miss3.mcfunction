# 由 tools/build_ch02.py 自動產生，請勿手動修改
particle minecraft:end_rod 32.0 162.0 1425.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 35.9 158.9 1425.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 39.9 155.8 1424.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 43.9 152.6 1424.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 47.8 149.5 1423.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 51.8 146.4 1423.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 55.7 143.2 1422.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 59.7 140.1 1422.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 63.6 137.0 1421.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 67.6 133.9 1421.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 71.5 130.8 1420.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 75.5 127.6 1420.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 79.4 124.5 1419.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 83.4 121.4 1419.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 87.3 118.2 1418.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 91.3 115.1 1418.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 95.2 112.0 1417.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 99.2 108.9 1417.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 103.2 105.8 1416.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 107.1 102.6 1416.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 111.1 99.5 1415.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 115.0 96.4 1415.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 119.0 93.2 1414.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 122.9 90.1 1414.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 126.9 87.0 1413.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 130.8 83.9 1413.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 134.8 80.8 1412.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 138.7 77.6 1412.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 142.7 74.5 1411.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 146.6 71.4 1411.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 150.6 68.2 1410.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 154.5 65.1 1410.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 158.5 62.0 1409.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:cloud 158.5 66 1409.5 1.5 6 1.5 0.05 160 force @a
particle minecraft:splash 158.5 64 1409.5 3 3 3 0 600 force @a
particle minecraft:explosion 158.5 63 1409.5 2 1 2 0 4 force @a
playsound minecraft:entity.generic.splash master @a 158.5 62 1409.5 14 0.5
playsound lnai:sfx.boom master @a 158.5 62 1409.5 10 0.7
scoreboard players add #esc ln 1
scoreboard players set #ek3 ln 1
execute if score #esc ln matches 1 run function ln:ch02/evdlg/evt_blind1
execute if score #esc ln matches 2.. run function ln:ch02/evdlg/evt_blind
