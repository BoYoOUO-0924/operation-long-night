# 由 tools/build_ch01.py 自動產生，請勿手動修改
execute store result score #h ln run data get entity @s Health
execute store result score #hb ln run data get entity @s HurtByTimestamp
scoreboard players set #real ln 0
execute if score #h ln matches ..999 if score #hb ln matches 1.. unless score @s ln = #hb ln run scoreboard players set #real ln 1
scoreboard players operation @s ln = #hb ln
execute if score #real ln matches 1 run scoreboard players add #cable ln 1
execute if score #real ln matches 1 at @s run particle minecraft:electric_spark ~ ~0.5 ~ 0.3 0.3 0.3 0.2 15 force @a
execute if score #real ln matches 1 at @s run playsound minecraft:block.anvil.land master @a ~ ~ ~ 0.6 1.8
execute if score #h ln matches ..999 run data modify entity @s Health set value 1000f
