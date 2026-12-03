# 由 tools/build_ch02.py 自動產生，請勿手動修改
kill @e[tag=ln_enemy]
clear @a[gamemode=adventure]
function ln:ch01/loadout
execute if score #scope ln matches 1 run item replace entity @a[gamemode=adventure] hotbar.5 with minecraft:spyglass
effect give @a[gamemode=adventure] instant_health 1 9 true
tellraw @a {"text": "[長夜] 補給已重新發放。", "color": "gray", "font": "lnai:ui"}
execute if score #stage ln matches 1 run tp @a[gamemode=adventure] 22.5 111 1266.5
execute if score #stage ln matches 1 run function ln:ch02/saboteurs
execute if score #stage ln matches 1 run scoreboard players set #rep ln 0
execute if score #stage ln matches 2 run function ln:ch02/to_roof
execute if score #stage ln matches 4 run function ln:ch02/wipe4
execute if score #stage ln matches 6 run function ln:ch02/wipe6
