# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players set #stage ln 7
scoreboard players set #t ln 0
kill @e[tag=c2_aim]
kill @e[tag=c2_node]
tp @e[tag=ln_ally] 35 64 1262
lnhud waypoint @a clear
lnhud objective @a
particle minecraft:explosion_emitter 42 64 1263 1 1 1 0 2 force @a
particle minecraft:large_smoke 42 64 1263 1.5 1.5 1.5 0.05 40 force @a
particle minecraft:lava 42 64 1263 1 1 1 0 20 force @a
playsound lnai:sfx.boom master @a 42 64 1263 8 0.9
playsound minecraft:entity.generic.explode master @a 42 64 1263 5.6 0.7
fill 43 64 1260 43 66 1265 cobbled_deepslate
fill 42 67 1259 43 68 1266 cobbled_deepslate
setblock 43 65 1262 air
setblock 43 66 1262 air
lnhud tint @a 80FFFFFF 20 flash
lnhud music @a ch05_after 80
execute if score #esc ln matches 3.. run lnhud cutscene @a ln:ch02_ending_all
execute if score #esc ln matches 1..2 run lnhud cutscene @a ln:ch02_ending_esc
execute if score #esc ln matches 0 run lnhud cutscene @a ln:ch02_ending_noesc
