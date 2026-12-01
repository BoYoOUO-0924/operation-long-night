# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players set #bh ln 0
execute if score #bh ln matches 0 as @a[tag=c2_op] at @s anchored eyes positioned ^ ^ ^135 if entity @e[tag=c2_lens,distance=..10] run scoreboard players set #bh ln 1
execute if score #bh ln matches 0 as @a[tag=c2_op] at @s anchored eyes positioned ^ ^ ^141 if entity @e[tag=c2_lens,distance=..10] run scoreboard players set #bh ln 1
execute if score #bh ln matches 0 as @a[tag=c2_op] at @s anchored eyes positioned ^ ^ ^147 if entity @e[tag=c2_lens,distance=..10] run scoreboard players set #bh ln 1
execute if score #bh ln matches 0 as @a[tag=c2_op] at @s anchored eyes positioned ^ ^ ^153 if entity @e[tag=c2_lens,distance=..10] run scoreboard players set #bh ln 1
execute if score #bh ln matches 0 as @a[tag=c2_op] at @s anchored eyes positioned ^ ^ ^159 if entity @e[tag=c2_lens,distance=..10] run scoreboard players set #bh ln 1
execute if score #bh ln matches 0 as @a[tag=c2_op] at @s anchored eyes positioned ^ ^ ^165 if entity @e[tag=c2_lens,distance=..10] run scoreboard players set #bh ln 1
execute if score #bh ln matches 0 as @a[tag=c2_op] at @s anchored eyes positioned ^ ^ ^171 if entity @e[tag=c2_lens,distance=..10] run scoreboard players set #bh ln 1
execute if score #bh ln matches 0 as @a[tag=c2_op] at @s anchored eyes positioned ^ ^ ^177 if entity @e[tag=c2_lens,distance=..10] run scoreboard players set #bh ln 1
execute if score #bh ln matches 0 as @a[tag=c2_op] at @s anchored eyes positioned ^ ^ ^183 if entity @e[tag=c2_lens,distance=..10] run scoreboard players set #bh ln 1
execute if score #bh ln matches 0 as @a[tag=c2_op] at @s anchored eyes positioned ^ ^ ^189 if entity @e[tag=c2_lens,distance=..10] run scoreboard players set #bh ln 1
execute if score #bh ln matches 0 as @a[tag=c2_op] at @s anchored eyes positioned ^ ^ ^195 if entity @e[tag=c2_lens,distance=..10] run scoreboard players set #bh ln 1
execute if score #bh ln matches 0 as @a[tag=c2_op] at @s anchored eyes positioned ^ ^ ^201 if entity @e[tag=c2_lens,distance=..10] run scoreboard players set #bh ln 1
execute if score #bh ln matches 0 as @a[tag=c2_op] at @s anchored eyes positioned ^ ^ ^207 if entity @e[tag=c2_lens,distance=..10] run scoreboard players set #bh ln 1
execute if score #bh ln matches 0 as @a[tag=c2_op] at @s anchored eyes positioned ^ ^ ^213 if entity @e[tag=c2_lens,distance=..10] run scoreboard players set #bh ln 1
execute if score #bh ln matches 1 run scoreboard players add #bl ln 1
execute if score #bh ln matches 0 as @a[tag=c2_op] run title @s actionbar {"text": "把光束移到巨砲砲管上方、發藍光的瞄準鏡頭", "color": "#F0E0A0", "font": "lnai:ui"}
execute if score #bh ln matches 1 if score #bl ln matches 0..14 as @a[tag=c2_op] run title @s actionbar {"text": "照到瞄準鏡頭了！▮▯▯▯ 穩住……", "color": "#FFF0A0", "font": "lnai:ui"}
execute if score #bh ln matches 1 if score #bl ln matches 15..29 as @a[tag=c2_op] run title @s actionbar {"text": "照到瞄準鏡頭了！▮▮▯▯ 穩住……", "color": "#FFF0A0", "font": "lnai:ui"}
execute if score #bh ln matches 1 if score #bl ln matches 30..44 as @a[tag=c2_op] run title @s actionbar {"text": "照到瞄準鏡頭了！▮▮▮▯ 穩住……", "color": "#FFF0A0", "font": "lnai:ui"}
execute if score #bh ln matches 1 if score #bl ln matches 45..60 as @a[tag=c2_op] run title @s actionbar {"text": "照到瞄準鏡頭了！▮▮▮▮ 穩住……", "color": "#FFF0A0", "font": "lnai:ui"}
execute if score #bh ln matches 1 as @e[tag=c2_lens] at @s run particle minecraft:end_rod ~ ~ ~ 1 1 1 0.05 3 force @a
execute if score #bl ln matches 60.. run function ln:ch02/blinded
