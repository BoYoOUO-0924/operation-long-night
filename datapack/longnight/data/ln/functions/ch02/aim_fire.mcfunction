# 由 tools/build_ch02.py 自動產生，請勿手動修改
execute as @e[tag=c2_aim] at @s run particle minecraft:explosion_emitter ~ ~1 ~ 0.5 0.5 0.5 0 1 force @a
execute as @e[tag=c2_aim] at @s run particle minecraft:block cobbled_deepslate ~ ~ ~ 2 1 2 0 80 force @a
execute as @e[tag=c2_aim] at @s run playsound lnai:sfx.boom master @a ~ ~ ~ 6 0.6
execute as @e[tag=c2_aim] at @s run playsound minecraft:entity.warden.sonic_boom master @a ~ ~ ~ 3 1.2
execute as @e[tag=c2_aim] at @s run fill ~-1 ~-2 ~-1 ~1 ~1 ~1 air replace minecraft:polished_deepslate_stairs
execute as @e[tag=c2_aim] at @s run fill ~-1 ~-2 ~-1 ~1 ~1 ~1 air replace minecraft:polished_deepslate_slab
execute as @e[tag=c2_aim] at @s run fill ~-1 ~-2 ~-1 ~1 ~1 ~1 air replace minecraft:polished_deepslate
execute as @e[tag=c2_aim] at @s run fill ~-1 ~-2 ~-1 ~1 ~1 ~1 air replace minecraft:iron_bars
execute as @e[tag=c2_aim] at @s run fill ~-1 ~-2 ~-1 ~1 ~1 ~1 air replace minecraft:chain
execute as @e[tag=c2_aim] at @s if block ~ ~-1 ~ air run setblock ~ ~-1 ~ cobbled_deepslate
execute as @e[tag=c2_aim] at @s as @a[gamemode=adventure,distance=..3] run function ln:ch02/beam_hit
execute as @a at @s run lnhud tint @s 30A0D0FF 8 flash
