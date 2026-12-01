# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players set #hit ln 0
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^142 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^145 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^148 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^151 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^154 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^157 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^160 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^163 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^166 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^169 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^172 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^175 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^178 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^181 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^184 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^187 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^190 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^193 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^196 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^199 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^202 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^205 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^208 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^211 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^214 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^217 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^220 if entity @e[tag=c2_clue_vent,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 1 run scoreboard players add #mk_vent ln 1
execute if score #hit ln matches 1 if score #mk_vent ln matches 0..9 run title @a[tag=ln_scope] actionbar {"text": "鎖定中 ▮▯▯▯ 穩住……", "color": "#7FD8FF", "font": "lnai:ui"}
execute if score #hit ln matches 1 if score #mk_vent ln matches 10..19 run title @a[tag=ln_scope] actionbar {"text": "鎖定中 ▮▮▯▯ 穩住……", "color": "#7FD8FF", "font": "lnai:ui"}
execute if score #hit ln matches 1 if score #mk_vent ln matches 20..29 run title @a[tag=ln_scope] actionbar {"text": "鎖定中 ▮▮▮▯ 穩住……", "color": "#7FD8FF", "font": "lnai:ui"}
execute if score #hit ln matches 1 if score #mk_vent ln matches 30..39 run title @a[tag=ln_scope] actionbar {"text": "鎖定中 ▮▮▮▮ 穩住……", "color": "#7FD8FF", "font": "lnai:ui"}
execute if score #hit ln matches 0 run scoreboard players set #mk_vent ln 0
execute if score #mk_vent ln matches 40.. run function ln:ch02/mark_vent
