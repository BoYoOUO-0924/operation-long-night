# 由 tools/build_ch01.py 自動產生，請勿手動修改
scoreboard players add @e[tag=c1_rockm] ln_age 1
execute as @e[tag=c1_rockm,scores={ln_age=..29}] at @s run particle minecraft:dust 0.9 0.5 0.1 1.5 ~ ~0.1 ~ 1 0 1 0 4 force @a
execute as @e[tag=c1_rock] at @s run tp @s ~ ~-0.5 ~
execute as @e[tag=c1_rockm,scores={ln_age=1}] at @s run playsound minecraft:block.gravel.break master @a ~ ~10 ~ 2 0.5
execute as @e[tag=c1_rockm,scores={ln_age=28..}] at @s run kill @e[tag=c1_rock,distance=..3,sort=nearest,limit=1]
execute as @e[tag=c1_rockm,scores={ln_age=28..}] at @s run particle minecraft:block cobbled_deepslate ~ ~0.5 ~ 0.8 0.4 0.8 0 60 force @a
execute as @e[tag=c1_rockm,scores={ln_age=28..}] at @s run particle minecraft:explosion ~ ~0.5 ~ 0.5 0.2 0.5 0 2 force @a
execute as @e[tag=c1_rockm,scores={ln_age=28..}] at @s run playsound minecraft:entity.generic.explode master @a ~ ~ ~ 2 0.6
execute as @e[tag=c1_rockm,scores={ln_age=28..}] at @s as @a[gamemode=adventure,distance=..2.5] run damage @s 5 minecraft:falling_block
kill @e[tag=c1_rockm,scores={ln_age=28..}]
