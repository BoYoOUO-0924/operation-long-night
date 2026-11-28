# 由 tools/build_ch02.py 自動產生，請勿手動修改
execute unless entity @a[tag=c2_op] on target run tag @s add c2_op
data remove entity @s interaction
effect give @a[tag=c2_op] slowness infinite 6 true
scoreboard players set @a ln_snk 0
kill @e[tag=c2_seatlbl]
execute as @a[tag=c2_op] at @s run playsound minecraft:block.lever.click master @a ~ ~ ~ 1 0.6
