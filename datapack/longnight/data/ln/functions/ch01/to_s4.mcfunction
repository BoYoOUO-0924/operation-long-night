# 由 tools/build_ch01.py 自動產生，請勿手動修改
scoreboard players set #stage ln 4
scoreboard players set #t ln 0
execute unless score #count ln matches 0.. run scoreboard players set #count ln 0
execute unless score #tl ln matches 1.. run scoreboard players set #tl ln 10800
execute store result score #players ln if entity @a[gamemode=adventure]
execute if score #players ln matches ..0 run scoreboard players set #players ln 1
function ln:ch01/arm
function ln:ch01/alert
scoreboard players set #dt ln 300
scoreboard players set #route ln 0
bossbar set ln:obj max 10800
bossbar set ln:obj color red
lnhud waypoint @a clear
execute unless score #rc ln matches 2 run lnhud waypoint @a 101 126 1462
execute unless score #rb ln matches 2 run lnhud waypoint @a 22 127 1324
execute unless score #ra ln matches 2 run lnhud waypoint @a 28 129 1290
lnhud music @a ch05_battle 40
execute unless score #near_b ln matches 1 run scoreboard players set #near_b ln 0
execute unless score #near_c ln matches 1.. run scoreboard players set #near_c ln 0
