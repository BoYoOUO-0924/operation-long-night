# 由 tools/build_ch02.py 自動產生，請勿手動修改
execute as @e[tag=c2_gun] at @s run tp @s ~ ~ ~ -98.7 0
particle minecraft:end_rod 32.0 162.0 1425.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 36.9 158.5 1425.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 41.7 155.0 1424.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 46.6 151.5 1423.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 51.5 148.0 1422.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 56.4 144.5 1422.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 61.2 141.0 1421.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 66.1 137.5 1420.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 71.0 134.0 1420.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 75.9 130.5 1419.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 80.7 127.0 1418.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 85.6 123.5 1417.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 90.5 120.0 1417.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 95.4 116.5 1416.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 100.2 113.0 1415.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 105.1 109.5 1414.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 110.0 106.0 1414.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 114.9 102.5 1413.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 119.7 99.0 1412.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 124.6 95.5 1412.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 129.5 92.0 1411.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 134.4 88.5 1410.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 139.2 85.0 1409.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 144.1 81.5 1409.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 149.0 78.0 1408.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 153.9 74.5 1407.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 158.7 71.0 1407.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 163.6 67.5 1406.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 168.5 64.0 1405.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:explosion_emitter 168.5 64 1405.5 1 1 1 0 2 force @a
particle minecraft:large_smoke 168.5 64 1405.5 1.5 1.5 1.5 0.05 40 force @a
particle minecraft:lava 168.5 64 1405.5 1 1 1 0 20 force @a
playsound lnai:sfx.boom master @a 168.5 64 1405.5 14 0.9
playsound minecraft:entity.generic.explode master @a 168.5 64 1405.5 9.8 0.7
particle minecraft:flash 32.0 162.0 1425.8 0 0 0 0 1 force @a
execute as @a at @s run playsound minecraft:entity.warden.sonic_boom master @s ~ ~ ~ 2 0.7
scoreboard players set #sk3 ln 1
