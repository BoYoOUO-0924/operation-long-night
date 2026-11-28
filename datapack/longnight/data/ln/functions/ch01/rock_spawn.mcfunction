# 由 tools/build_ch01.py 自動產生，請勿手動修改
scoreboard players set #rk ln 0
execute as @r[gamemode=adventure] at @s run summon marker ~ ~ ~ {Tags:["ln","c1_rockm","c1_rnew"]}
execute as @e[tag=c1_rnew] at @s run spreadplayers ~ ~ 0 7 false @s
scoreboard players set @e[tag=c1_rnew] ln_age 0
execute as @e[tag=c1_rnew] at @s run summon block_display ~ ~14 ~ {Tags:["ln","c1_rock"],brightness:{sky:9,block:9},view_range:3f,block_state:{Name:"minecraft:cobbled_deepslate"},transformation:{left_rotation:[0.2f,0.3f,0.1f,0.93f],right_rotation:[0f,0f,0f,1f],translation:[-0.8f,0f,-0.8f],scale:[1.6f,1.4f,1.6f]}}
tag @e[tag=c1_rnew] remove c1_rnew
