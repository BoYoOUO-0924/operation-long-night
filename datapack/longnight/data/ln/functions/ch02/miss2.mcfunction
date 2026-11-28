# 由 tools/build_ch02.py 自動產生，請勿手動修改
particle minecraft:end_rod 28.7 162.0 1414.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 32.6 159.1 1413.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 36.6 156.3 1411.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 40.5 153.4 1409.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 44.4 150.6 1407.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 48.3 147.7 1406.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 52.2 144.9 1404.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 56.1 142.0 1402.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 60.0 139.1 1400.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 63.9 136.3 1399.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 67.8 133.4 1397.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 71.7 130.6 1395.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 75.6 127.7 1394.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 79.5 124.9 1392.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 83.4 122.0 1390.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 87.4 119.1 1388.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 91.3 116.3 1387.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 95.2 113.4 1385.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 99.1 110.6 1383.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 103.0 107.7 1382.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 106.9 104.9 1380.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 110.8 102.0 1378.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 114.7 99.1 1376.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 118.6 96.3 1375.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 122.5 93.4 1373.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 126.4 90.6 1371.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 130.3 87.7 1370.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 134.2 84.9 1368.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 138.1 82.0 1366.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 142.1 79.1 1364.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 146.0 76.3 1363.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 149.9 73.4 1361.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 153.8 70.6 1359.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 157.7 67.7 1357.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 161.6 64.9 1356.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 165.5 62.0 1354.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:cloud 165.5 66 1354.5 1.5 6 1.5 0.05 160 force @a
particle minecraft:splash 165.5 64 1354.5 3 3 3 0 600 force @a
particle minecraft:explosion 165.5 63 1354.5 2 1 2 0 4 force @a
playsound minecraft:entity.generic.splash master @a 165.5 62 1354.5 14 0.5
playsound lnai:sfx.boom master @a 165.5 62 1354.5 10 0.7
scoreboard players add #esc ln 1
scoreboard players set #ek2 ln 1
execute if score #esc ln matches 1 run function ln:ch02/evdlg/evt_blind1
execute if score #esc ln matches 2.. run function ln:ch02/evdlg/evt_blind
