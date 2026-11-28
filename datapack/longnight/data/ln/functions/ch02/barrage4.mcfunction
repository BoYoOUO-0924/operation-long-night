# 由 tools/build_ch02.py 自動產生，請勿手動修改
execute as @e[tag=c2_gun] at @s run tp @s ~ ~ ~ -83.2 0
particle minecraft:end_rod 32.2 162.0 1437.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 37.2 158.6 1438.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 42.3 155.2 1438.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 47.3 151.9 1439.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 52.4 148.5 1440.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 57.4 145.1 1440.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 62.5 141.7 1441.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 67.5 138.3 1442.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 72.6 135.0 1442.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 77.6 131.6 1443.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 82.6 128.2 1443.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 87.7 124.8 1444.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 92.7 121.4 1445.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 97.8 118.1 1445.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 102.8 114.7 1446.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 107.9 111.3 1446.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 112.9 107.9 1447.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 118.0 104.6 1448.1 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 123.0 101.2 1448.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 128.0 97.8 1449.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 133.1 94.4 1450.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 138.1 91.0 1450.6 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 143.2 87.7 1451.2 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 148.2 84.3 1451.8 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 153.3 80.9 1452.4 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 158.3 77.5 1453.0 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 163.4 74.1 1453.7 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 168.4 70.8 1454.3 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 173.5 67.4 1454.9 0.1 0.1 0.1 0 2 force @a
particle minecraft:end_rod 178.5 64.0 1455.5 0.1 0.1 0.1 0 2 force @a
particle minecraft:explosion_emitter 178.5 64 1455.5 1 1 1 0 2 force @a
particle minecraft:large_smoke 178.5 64 1455.5 1.5 1.5 1.5 0.05 40 force @a
particle minecraft:lava 178.5 64 1455.5 1 1 1 0 20 force @a
playsound lnai:sfx.boom master @a 178.5 64 1455.5 16 0.9
playsound minecraft:entity.generic.explode master @a 178.5 64 1455.5 11.2 0.7
particle minecraft:flash 32.2 162.0 1437.7 0 0 0 0 1 force @a
execute as @a at @s run playsound minecraft:entity.warden.sonic_boom master @s ~ ~ ~ 2 0.5
scoreboard players set #sk4 ln 1
lnhud tint @a 50FFFFFF 20 flash
