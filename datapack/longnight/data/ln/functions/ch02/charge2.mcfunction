# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players add #pt ln 1
execute store result bossbar ln:obj value run scoreboard players get #pt ln
execute as @e[tag=c2_gun] at @s run tp @s ~ ~ ~ ~0.072 ~
function ln:ch02/lens_follow
particle minecraft:electric_spark 28.7 162.0 1414.7 1.5 1.5 1.5 0.3 6 force @a
scoreboard players operation #tm ln = #pt ln
scoreboard players set #k ln 20
scoreboard players operation #tm ln %= #k ln
execute if score #tm ln matches 0 as @a at @s run playsound minecraft:block.beacon.ambient master @s ~ ~ ~ 2 0.77
execute if score #blinded ln matches 0 if entity @a[tag=c2_op] run function ln:ch02/beam_check
execute if entity @a[tag=c2_op] if entity @e[tag=c2_sniper] run function ln:ch02/laser
execute as @e[tag=c2_lens] at @s run particle minecraft:dust 0.3 0.8 1 4 ~ ~ ~ 1.2 1.2 1.2 0 6 force @a
execute unless entity @a[tag=c2_op] run scoreboard players set #sn ln -20
execute if score #pt ln matches 180.. run function ln:ch02/fire2
