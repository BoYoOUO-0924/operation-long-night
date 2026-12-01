# 由 tools/build_ch02.py 自動產生，請勿手動修改
execute positioned 0 0 0 run function ln:build/ch02_path
execute if score #seg ln matches 0 run tp @a[gamemode=adventure] 26.5 111 1266.5
execute if score #seg ln matches 1 run tp @a[gamemode=adventure] 43.5 95 1255.5
execute if score #seg ln matches 2 run tp @a[gamemode=adventure] 44.5 79 1292.5
execute if score #seg ln matches 0 run tp @e[tag=ln_ally] 26.5 111 1266.5
execute if score #seg ln matches 1 run tp @e[tag=ln_ally] 43.5 95 1255.5
execute if score #seg ln matches 2 run tp @e[tag=ln_ally] 44.5 79 1292.5
execute if score #seg ln matches 0 run scoreboard players set #ai ln 0
execute if score #seg ln matches 1 run scoreboard players set #ai ln 17
execute if score #seg ln matches 2 run scoreboard players set #ai ln 51
execute if score #seg ln matches 0 run tp @e[tag=c2_aim] 21.5 116 1267.5
execute if score #seg ln matches 1 run tp @e[tag=c2_aim] 42.5 98 1261.5
execute if score #seg ln matches 2 run tp @e[tag=c2_aim] 42.5 80.5 1287.5
scoreboard players operation @a ln_cp = #seg ln
scoreboard players set #hold ln 0
scoreboard players set #t ln 160
execute if score #fox ln matches 1 run fill 42 86 1274 43 90 1274 air replace barrier
execute if score #fox ln matches 1 run kill @e[tag=c2_foxbtn]
execute if score #fox ln matches 1 run kill @e[tag=c2_foxlbl]
execute if score #fox ln matches 1 run kill @e[tag=c2_rubble]
execute if score #fox ln matches 1 run lnhud anim @e[tag=ln_fox] stop
execute if score #fox ln matches 1 as @e[tag=ln_fox] run data merge entity @s {NoAI:0b}
execute if score #fox ln matches 1 run scoreboard players set #fox ln 0
function ln:ch02/evdlg/evt_s6_fail
