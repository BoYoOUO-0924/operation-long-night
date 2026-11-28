# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players add #ek1 ln 1
execute if score #ek1 ln matches ..60 as @e[tag=c2_esc1] at @s run tp @s ~0.05 ~ ~-0.1 ~-1.5 ~
execute if score #ek1 ln matches 61.. as @e[tag=c2_esc1] at @s run tp @s ^ ^ ^0.45
execute if score #ek1 ln matches 61.. as @e[tag=c2_esc1] at @s run particle minecraft:cloud ^ ^ ^-7 0.6 0.2 0.6 0.02 2 force @a
execute if score #ek1 ln matches 360.. run kill @e[tag=c2_esc1]
execute if score #ek1 ln matches 360.. run scoreboard players set #ek1 ln -1
