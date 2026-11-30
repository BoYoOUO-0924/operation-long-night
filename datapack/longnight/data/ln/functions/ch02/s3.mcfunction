# 由 tools/build_ch02.py 自動產生，請勿手動修改
function ln:ch02/embers
execute if score #t ln matches 20..80 run particle minecraft:block deepslate -11.5 154 1432.5 6 3 6 0 60 force @a
execute if score #t ln matches 20..80 run particle minecraft:large_smoke -11.5 155 1432.5 6 3 6 0.05 20 force @a
execute if score #t ln matches 20 as @a at @s run playsound minecraft:entity.warden.emerge master @s ~ ~ ~ 2 0.5
execute if score #t ln matches 40 run kill @e[tag=c2_pillar]
execute if score #t ln matches 60..259 as @e[tag=c2_gun] at @s run tp @s ~ ~0.140 ~
execute if score #t ln matches 60..259 run particle minecraft:block deepslate -11.5 153 1432.5 7 1 7 0 25 force @a
execute if score #t ln matches 200..320 run particle minecraft:electric_spark -11.5 162 1432.5 4 2 4 0.5 30 force @a
execute if score #t ln matches 200 as @a at @s run playsound minecraft:block.beacon.activate master @s ~ ~ ~ 2 0.5
execute if score #t ln matches 230 as @a at @s run playsound minecraft:entity.warden.sonic_charge master @s ~ ~ ~ 2 0.6
execute if score #t ln matches 340..440 run function ln:ch02/shield
execute if score #t ln matches 440 run kill @e[tag=c2_shield]
function ln:ch02/lens_follow
