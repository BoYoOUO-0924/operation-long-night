# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players set #hit ln 0
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^113 if entity @e[tag=c2_clue_crack,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^116 if entity @e[tag=c2_clue_crack,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^119 if entity @e[tag=c2_clue_crack,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^122 if entity @e[tag=c2_clue_crack,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^125 if entity @e[tag=c2_clue_crack,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^128 if entity @e[tag=c2_clue_crack,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^131 if entity @e[tag=c2_clue_crack,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^134 if entity @e[tag=c2_clue_crack,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^137 if entity @e[tag=c2_clue_crack,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^140 if entity @e[tag=c2_clue_crack,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^143 if entity @e[tag=c2_clue_crack,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^146 if entity @e[tag=c2_clue_crack,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^149 if entity @e[tag=c2_clue_crack,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^152 if entity @e[tag=c2_clue_crack,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^155 if entity @e[tag=c2_clue_crack,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^158 if entity @e[tag=c2_clue_crack,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^161 if entity @e[tag=c2_clue_crack,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^164 if entity @e[tag=c2_clue_crack,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^167 if entity @e[tag=c2_clue_crack,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^170 if entity @e[tag=c2_clue_crack,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^173 if entity @e[tag=c2_clue_crack,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^176 if entity @e[tag=c2_clue_crack,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^179 if entity @e[tag=c2_clue_crack,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^182 if entity @e[tag=c2_clue_crack,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^185 if entity @e[tag=c2_clue_crack,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^188 if entity @e[tag=c2_clue_crack,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^191 if entity @e[tag=c2_clue_crack,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 1 run scoreboard players add #mk_crack ln 1
execute if score #hit ln matches 1 if score #mk_crack ln matches 0..9 run title @a[tag=ln_scope] actionbar {"text": "鎖定中 ▮▯▯▯ 穩住……", "color": "#7FD8FF", "font": "lnai:ui"}
execute if score #hit ln matches 1 if score #mk_crack ln matches 10..19 run title @a[tag=ln_scope] actionbar {"text": "鎖定中 ▮▮▯▯ 穩住……", "color": "#7FD8FF", "font": "lnai:ui"}
execute if score #hit ln matches 1 if score #mk_crack ln matches 20..29 run title @a[tag=ln_scope] actionbar {"text": "鎖定中 ▮▮▮▯ 穩住……", "color": "#7FD8FF", "font": "lnai:ui"}
execute if score #hit ln matches 1 if score #mk_crack ln matches 30..39 run title @a[tag=ln_scope] actionbar {"text": "鎖定中 ▮▮▮▮ 穩住……", "color": "#7FD8FF", "font": "lnai:ui"}
execute if score #hit ln matches 0 run scoreboard players set #mk_crack ln 0
execute if score #mk_crack ln matches 40.. run function ln:ch02/mark_crack
