# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players set #hit ln 0
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^141 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^144 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^147 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^150 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^153 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^156 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^159 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^162 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^165 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^168 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^171 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^174 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^177 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^180 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^183 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^186 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^189 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^192 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^195 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^198 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^201 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^204 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^207 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^210 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^213 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^216 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^219 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 1 run scoreboard players add #mk_vent ln 1
execute if score #hit ln matches 1 if score #mk_vent ln matches 0..9 run title @a[tag=ln_scope] actionbar {"text": "鎖定中 ▮▯▯▯ 穩住……", "color": "#7FD8FF", "font": "lnai:ui"}
execute if score #hit ln matches 1 if score #mk_vent ln matches 10..19 run title @a[tag=ln_scope] actionbar {"text": "鎖定中 ▮▮▯▯ 穩住……", "color": "#7FD8FF", "font": "lnai:ui"}
execute if score #hit ln matches 1 if score #mk_vent ln matches 20..29 run title @a[tag=ln_scope] actionbar {"text": "鎖定中 ▮▮▮▯ 穩住……", "color": "#7FD8FF", "font": "lnai:ui"}
execute if score #hit ln matches 1 if score #mk_vent ln matches 30..39 run title @a[tag=ln_scope] actionbar {"text": "鎖定中 ▮▮▮▮ 穩住……", "color": "#7FD8FF", "font": "lnai:ui"}
execute if score #hit ln matches 0 run scoreboard players set #mk_vent ln 0
execute if score #mk_vent ln matches 40.. run function ln:ch02/mark_vent
