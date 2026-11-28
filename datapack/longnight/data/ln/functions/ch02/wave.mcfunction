# 由 tools/build_ch02.py 自動產生，請勿手動修改
execute store result score #alive ln if entity @e[tag=ln_enemy]
scoreboard players operation #extra ln = #esc ln
execute positioned 10 112 1290 run function ln:ch02/sq/south
execute if score #lvl ln matches 1.. positioned 44 79 1293 run function ln:ch02/sq/cliff
