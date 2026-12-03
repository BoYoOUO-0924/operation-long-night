# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players set #stage ln 6
scoreboard players set #t ln 0
kill @e[tag=c2_shutter]
execute as @e[tag=c2_gun] at @s run tp @s ~ ~ ~ -167.1 0
function ln:ch02/lens_follow
function ln:ch02/nodes
scoreboard players set #seg ln 0
scoreboard players set #fox ln 0
scoreboard players set #ai ln 0
scoreboard players set #hold ln 0
scoreboard players set @a ln_cp 0
tp @a[gamemode=adventure] 23.5 111 1266.5 -90 0
tp @e[tag=ln_baiya] 23.5 111 1265.3 -90 0
tp @e[tag=ln_tank] 22.5 111 1267.5 -90 0
tp @e[tag=ln_fox] 22.5 111 1265.5 -90 0
summon marker 21.5 116 1267.5 {Tags:["ln","c2_aim"]}
bossbar set ln:obj visible false
lnhud waypoint @a 42 64 1263
lnhud music @a ch02_escape 30
