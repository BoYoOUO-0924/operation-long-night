# 由 tools/build_ch02.py 自動產生，請勿手動修改
execute as @e[tag=c2_node] if score @s ln_age = #ai ln run tag @s add c2_next
execute if score #fox ln matches 1 as @e[tag=c2_aim] at @s facing entity @e[tag=c2_next,limit=1] feet run tp @s ^ ^ ^0.085
execute unless score #fox ln matches 1 as @e[tag=c2_aim] at @s facing entity @e[tag=c2_next,limit=1] feet run tp @s ^ ^ ^0.170
execute as @e[tag=c2_aim] at @s if entity @e[tag=c2_next,distance=..0.3] run scoreboard players add #ai ln 1
tag @e[tag=c2_next] remove c2_next
