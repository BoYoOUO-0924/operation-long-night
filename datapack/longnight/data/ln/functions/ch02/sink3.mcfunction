# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players add #sk3 ln 1
execute as @e[tag=c2_bow3] at @s run tp @s ~ ~-0.035 ~-0.01 ~ ~0.22
execute as @e[tag=c2_stern3] at @s run tp @s ~ ~-0.035 ~0.01 ~ ~-0.22
execute if score #sk3 ln matches ..150 run particle minecraft:flame 168.5 63 1405.5 2 2 6 0.02 10 force @a
execute if score #sk3 ln matches ..190 run particle minecraft:large_smoke 168.5 68 1405.5 2 3 6 0.03 8 force @a
execute if score #sk3 ln matches 25 run kill @e[tag=c2_lamp3,limit=2,sort=random]
execute if score #sk3 ln matches 60 run kill @e[tag=c2_lamp3,limit=1,sort=random]
execute if score #sk3 ln matches 100 run kill @e[tag=c2_lamp3]
execute if score #sk3 ln matches 100 run particle minecraft:explosion_emitter 168.5 63 1405.5 3 1 6 0 2 force @a
execute if score #sk3 ln matches 100 run playsound lnai:sfx.boom master @a 168.5 63 1405.5 10 0.5
execute if score #sk3 ln matches 240.. run kill @e[tag=c2_ship3]
execute if score #sk3 ln matches 240.. run scoreboard players set #sk3 ln -1
