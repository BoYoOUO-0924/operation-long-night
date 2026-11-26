# 由 tools/build_ch01.py 自動產生，請勿手動修改
execute if score #c1tp ln matches 1 as @e[tag=c1_tech] at @s facing 7 120.2 1331 run tp @s ^ ^ ^0.2
execute if score #c1tp ln matches 1 as @e[tag=c1_tech] at @s positioned 7 120 1331 if entity @s[distance=..1.5] run scoreboard players add #c1tp ln 1
execute if score #c1tp ln matches 2 as @e[tag=c1_tech] at @s facing 8 122.2 1329 run tp @s ^ ^ ^0.2
execute if score #c1tp ln matches 2 as @e[tag=c1_tech] at @s positioned 8 122 1329 if entity @s[distance=..1.5] run scoreboard players add #c1tp ln 1
execute if score #c1tp ln matches 3 as @e[tag=c1_tech] at @s facing 9 123.2 1326 run tp @s ^ ^ ^0.2
execute if score #c1tp ln matches 3 as @e[tag=c1_tech] at @s positioned 9 123 1326 if entity @s[distance=..1.5] run scoreboard players add #c1tp ln 1
execute if score #c1tp ln matches 4 as @e[tag=c1_tech] at @s facing 10 123.2 1323 run tp @s ^ ^ ^0.2
execute if score #c1tp ln matches 4 as @e[tag=c1_tech] at @s positioned 10 123 1323 if entity @s[distance=..1.5] run scoreboard players add #c1tp ln 1
execute if score #c1tp ln matches 5 as @e[tag=c1_tech] at @s facing 11 124.2 1321 run tp @s ^ ^ ^0.2
execute if score #c1tp ln matches 5 as @e[tag=c1_tech] at @s positioned 11 124 1321 if entity @s[distance=..1.5] run scoreboard players add #c1tp ln 1
execute if score #c1tp ln matches 6 as @e[tag=c1_tech] at @s facing 12 125.2 1318 run tp @s ^ ^ ^0.2
execute if score #c1tp ln matches 6 as @e[tag=c1_tech] at @s positioned 12 125 1318 if entity @s[distance=..1.5] run scoreboard players add #c1tp ln 1
execute if score #c1tp ln matches 7 as @e[tag=c1_tech] at @s facing 13 125.2 1315 run tp @s ^ ^ ^0.2
execute if score #c1tp ln matches 7 as @e[tag=c1_tech] at @s positioned 13 125 1315 if entity @s[distance=..1.5] run scoreboard players add #c1tp ln 1
execute if score #c1tp ln matches 8 as @e[tag=c1_tech] at @s facing 15 125.2 1313 run tp @s ^ ^ ^0.2
execute if score #c1tp ln matches 8 as @e[tag=c1_tech] at @s positioned 15 125 1313 if entity @s[distance=..1.5] run scoreboard players add #c1tp ln 1
execute if score #c1tp ln matches 9 as @e[tag=c1_tech] at @s facing 16 125.2 1310 run tp @s ^ ^ ^0.2
execute if score #c1tp ln matches 9 as @e[tag=c1_tech] at @s positioned 16 125 1310 if entity @s[distance=..1.5] run scoreboard players add #c1tp ln 1
execute if score #c1tp ln matches 10 as @e[tag=c1_tech] at @s facing 18 127.2 1308 run tp @s ^ ^ ^0.2
execute if score #c1tp ln matches 10 as @e[tag=c1_tech] at @s positioned 18 127 1308 if entity @s[distance=..1.5] run scoreboard players add #c1tp ln 1
execute if score #c1tp ln matches 11 as @e[tag=c1_tech] at @s facing 19 127.2 1305 run tp @s ^ ^ ^0.2
execute if score #c1tp ln matches 11 as @e[tag=c1_tech] at @s positioned 19 127 1305 if entity @s[distance=..1.5] run scoreboard players add #c1tp ln 1
execute if score #c1tp ln matches 12 as @e[tag=c1_tech] at @s facing 21 128.2 1302 run tp @s ^ ^ ^0.2
execute if score #c1tp ln matches 12 as @e[tag=c1_tech] at @s positioned 21 128 1302 if entity @s[distance=..1.5] run scoreboard players add #c1tp ln 1
execute if score #c1tp ln matches 13 as @e[tag=c1_tech] at @s facing 22 128.2 1300 run tp @s ^ ^ ^0.2
execute if score #c1tp ln matches 13 as @e[tag=c1_tech] at @s positioned 22 128 1300 if entity @s[distance=..1.5] run scoreboard players add #c1tp ln 1
execute if score #c1tp ln matches 14 as @e[tag=c1_tech] at @s facing 24 129.2 1297 run tp @s ^ ^ ^0.2
execute if score #c1tp ln matches 14 as @e[tag=c1_tech] at @s positioned 24 129 1297 if entity @s[distance=..1.5] run scoreboard players add #c1tp ln 1
scoreboard players add #c1tpt ln 1
execute if score #c1tp ln matches 15.. run function ln:ch01/truck_stop
execute if score #c1tpt ln matches 600.. run function ln:ch01/truck_stop
