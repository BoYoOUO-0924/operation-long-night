# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players set #hit ln 0
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^143 if entity @e[tag=c2_clue_cable,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^146 if entity @e[tag=c2_clue_cable,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^149 if entity @e[tag=c2_clue_cable,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^152 if entity @e[tag=c2_clue_cable,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^155 if entity @e[tag=c2_clue_cable,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^158 if entity @e[tag=c2_clue_cable,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^161 if entity @e[tag=c2_clue_cable,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^164 if entity @e[tag=c2_clue_cable,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^167 if entity @e[tag=c2_clue_cable,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^170 if entity @e[tag=c2_clue_cable,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^173 if entity @e[tag=c2_clue_cable,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^176 if entity @e[tag=c2_clue_cable,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^179 if entity @e[tag=c2_clue_cable,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^182 if entity @e[tag=c2_clue_cable,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^185 if entity @e[tag=c2_clue_cable,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^188 if entity @e[tag=c2_clue_cable,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^191 if entity @e[tag=c2_clue_cable,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^194 if entity @e[tag=c2_clue_cable,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^197 if entity @e[tag=c2_clue_cable,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^200 if entity @e[tag=c2_clue_cable,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^203 if entity @e[tag=c2_clue_cable,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^206 if entity @e[tag=c2_clue_cable,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^209 if entity @e[tag=c2_clue_cable,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^212 if entity @e[tag=c2_clue_cable,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^215 if entity @e[tag=c2_clue_cable,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^218 if entity @e[tag=c2_clue_cable,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 0 as @a[tag=ln_scope] at @s anchored eyes positioned ^ ^ ^221 if entity @e[tag=c2_clue_cable,distance=..4.5] run scoreboard players set #hit ln 1
execute if score #hit ln matches 1 run scoreboard players add #mk_cable ln 1
execute if score #hit ln matches 1 if score #mk_cable ln matches 0..9 run title @a[tag=ln_scope] actionbar {"text": "鎖定中 ▮▯▯▯ 穩住……", "color": "#7FD8FF", "font": "lnai:ui"}
execute if score #hit ln matches 1 if score #mk_cable ln matches 10..19 run title @a[tag=ln_scope] actionbar {"text": "鎖定中 ▮▮▯▯ 穩住……", "color": "#7FD8FF", "font": "lnai:ui"}
execute if score #hit ln matches 1 if score #mk_cable ln matches 20..29 run title @a[tag=ln_scope] actionbar {"text": "鎖定中 ▮▮▮▯ 穩住……", "color": "#7FD8FF", "font": "lnai:ui"}
execute if score #hit ln matches 1 if score #mk_cable ln matches 30..39 run title @a[tag=ln_scope] actionbar {"text": "鎖定中 ▮▮▮▮ 穩住……", "color": "#7FD8FF", "font": "lnai:ui"}
execute if score #hit ln matches 0 run scoreboard players set #mk_cable ln 0
execute if score #mk_cable ln matches 40.. run function ln:ch02/mark_cable
