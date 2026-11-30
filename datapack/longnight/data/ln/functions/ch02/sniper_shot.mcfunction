# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players set #sn ln -40
execute as @e[tag=c2_sniper] at @s run playsound minecraft:entity.firework_rocket.blast master @a ~ ~ ~ 4 0.5
execute as @e[tag=c2_sniper] at @s anchored eyes facing entity @a[tag=c2_op,limit=1] eyes run particle minecraft:crit ^ ^ ^2 0 0 0 0 1 force @a
execute as @e[tag=c2_sniper] at @s anchored eyes facing entity @a[tag=c2_op,limit=1] eyes run particle minecraft:crit ^ ^ ^5 0 0 0 0 1 force @a
execute as @e[tag=c2_sniper] at @s anchored eyes facing entity @a[tag=c2_op,limit=1] eyes run particle minecraft:crit ^ ^ ^8 0 0 0 0 1 force @a
execute as @e[tag=c2_sniper] at @s anchored eyes facing entity @a[tag=c2_op,limit=1] eyes run particle minecraft:crit ^ ^ ^11 0 0 0 0 1 force @a
execute as @e[tag=c2_sniper] at @s anchored eyes facing entity @a[tag=c2_op,limit=1] eyes run particle minecraft:crit ^ ^ ^14 0 0 0 0 1 force @a
execute as @e[tag=c2_sniper] at @s anchored eyes facing entity @a[tag=c2_op,limit=1] eyes run particle minecraft:crit ^ ^ ^17 0 0 0 0 1 force @a
execute as @e[tag=c2_sniper] at @s anchored eyes facing entity @a[tag=c2_op,limit=1] eyes run particle minecraft:crit ^ ^ ^20 0 0 0 0 1 force @a
execute as @e[tag=c2_sniper] at @s anchored eyes facing entity @a[tag=c2_op,limit=1] eyes run particle minecraft:crit ^ ^ ^23 0 0 0 0 1 force @a
execute as @e[tag=c2_sniper] at @s anchored eyes facing entity @a[tag=c2_op,limit=1] eyes run particle minecraft:crit ^ ^ ^26 0 0 0 0 1 force @a
execute as @e[tag=c2_sniper] at @s anchored eyes facing entity @a[tag=c2_op,limit=1] eyes run particle minecraft:crit ^ ^ ^29 0 0 0 0 1 force @a
execute as @e[tag=c2_sniper] at @s anchored eyes facing entity @a[tag=c2_op,limit=1] eyes run particle minecraft:crit ^ ^ ^32 0 0 0 0 1 force @a
execute as @e[tag=c2_sniper] at @s anchored eyes facing entity @a[tag=c2_op,limit=1] eyes run particle minecraft:crit ^ ^ ^35 0 0 0 0 1 force @a
execute as @e[tag=c2_sniper] at @s anchored eyes facing entity @a[tag=c2_op,limit=1] eyes run particle minecraft:crit ^ ^ ^38 0 0 0 0 1 force @a
execute as @e[tag=c2_sniper] at @s anchored eyes facing entity @a[tag=c2_op,limit=1] eyes run particle minecraft:crit ^ ^ ^41 0 0 0 0 1 force @a
execute as @a[tag=c2_op] run damage @s 4 minecraft:arrow
execute as @a[tag=c2_op] run function ln:ch02/seat_off
