# 由 tools/build_ch02.py 自動產生，請勿手動修改
function ln:ch02/dlg/s2
function ln:ch02/embers
function ln:ch02/clue_fx
execute if score #scope ln matches 0 positioned 22.5 111 1266.5 if entity @a[gamemode=adventure,distance=..7] run function ln:ch02/got_scope
execute if score #scope ln matches 1 run scoreboard players add #st ln 1
scoreboard players operation #tm ln = #st ln
scoreboard players set #k ln 600
scoreboard players operation #tm ln %= #k ln
execute store result score #alive ln if entity @e[tag=ln_enemy]
scoreboard players set #extra ln 0
execute if score #st ln matches 300.. if score #tm ln matches 300 positioned 10 112 1290 run function ln:ch02/sq/south
execute as @e[tag=c2_zone] at @s run particle minecraft:dust 0.4 0.8 1 3 ~ ~ ~ 4 3 4 0 2 force @a
execute if score #scope ln matches 1 if score #mk_vent ln matches 0..39 if entity @a[tag=ln_scope] run function ln:ch02/scope_vent
execute if score #st ln matches 1000 if score #mk_vent ln matches 0..39 run function ln:ch02/evdlg/evt_hint_vent
execute if score #st ln matches 1600 if score #mk_vent ln matches 0..39 run summon block_display -17.5 163.5 1438.5 {Tags:["ln","c2_hintglow"],Glowing:1b,glow_color_override:16766720,view_range:12f,block_state:{Name:"minecraft:glass"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-1.5f,0f,-1.5f],scale:[3f,4f,3f]}}
execute if score #scope ln matches 1 if score #mk_cable ln matches 0..39 if entity @a[tag=ln_scope] run function ln:ch02/scope_cable
execute if score #st ln matches 1000 if score #mk_cable ln matches 0..39 run function ln:ch02/evdlg/evt_hint_cable
execute if score #st ln matches 1600 if score #mk_cable ln matches 0..39 run summon block_display -5.5 156.5 1444.5 {Tags:["ln","c2_hintglow"],Glowing:1b,glow_color_override:16766720,view_range:12f,block_state:{Name:"minecraft:glass"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-1.5f,0f,-1.5f],scale:[3f,4f,3f]}}
execute if score #scope ln matches 1 if score #mk_crack ln matches 0..39 if entity @a[tag=ln_scope] run function ln:ch02/scope_crack
execute if score #st ln matches 1000 if score #mk_crack ln matches 0..39 run function ln:ch02/evdlg/evt_hint_crack
execute if score #st ln matches 1600 if score #mk_crack ln matches 0..39 run summon block_display -26.5 152.5 1408.5 {Tags:["ln","c2_hintglow"],Glowing:1b,glow_color_override:16766720,view_range:12f,block_state:{Name:"minecraft:glass"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-1.5f,0f,-1.5f],scale:[3f,4f,3f]}}
