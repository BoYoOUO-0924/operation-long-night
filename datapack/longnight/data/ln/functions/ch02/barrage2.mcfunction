# 由 tools/build_ch02.py 自動產生，請勿手動修改
execute as @e[tag=c2_gun] at @s run tp @s ~ ~ ~ -113.9 0
particle minecraft:end_rod 28.7 162.0 1414.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 33.5 158.8 1412.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 38.2 155.7 1410.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 42.9 152.5 1408.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 47.7 149.4 1406.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 52.4 146.2 1404.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 57.1 143.0 1402.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 61.9 139.9 1400.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 66.6 136.7 1398.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 71.3 133.5 1396.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 76.1 130.4 1394.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 80.8 127.2 1391.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 85.5 124.1 1389.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 90.3 120.9 1387.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 95.0 117.7 1385.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 99.8 114.6 1383.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 104.5 111.4 1381.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 109.2 108.3 1379.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 114.0 105.1 1377.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 118.7 101.9 1375.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 123.4 98.8 1373.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 128.2 95.6 1371.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 132.9 92.5 1369.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 137.6 89.3 1367.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 142.4 86.1 1365.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 147.1 83.0 1362.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 151.8 79.8 1360.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 156.6 76.6 1358.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 161.3 73.5 1356.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 166.0 70.3 1354.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 170.8 67.2 1352.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 175.5 64.0 1350.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:explosion_emitter 175.5 64 1350.5 1 1 1 0 2 force @a
particle minecraft:large_smoke 175.5 64 1350.5 1.5 1.5 1.5 0.05 40 force @a
particle minecraft:lava 175.5 64 1350.5 1 1 1 0 20 force @a
playsound lnai:sfx.boom master @a 175.5 64 1350.5 14 0.9
playsound minecraft:entity.generic.explode master @a 175.5 64 1350.5 9.8 0.7
particle minecraft:flash 28.7 162.0 1414.7 0 0 0 0 1 force @a
execute as @a at @s run playsound minecraft:entity.warden.sonic_boom master @s ~ ~ ~ 2 0.7
scoreboard players set #sk2 ln 1
