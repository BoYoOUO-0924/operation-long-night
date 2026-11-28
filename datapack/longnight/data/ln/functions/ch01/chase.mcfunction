# 由 tools/build_ch01.py 自動產生，請勿手動修改
scoreboard players add #ch ln 1
scoreboard players set #callout ln 1
execute if score #ch ln matches 200.. if score #alive ln < #maxc ln if score #crt ln matches 0 run function ln:ch01/sq/gate_inside
execute if score #ch ln matches 200.. if score #alive ln < #maxc ln if score #crt ln matches 1 run function ln:ch01/sq/south_cape
execute if score #ch ln matches 200.. if score #alive ln < #maxc ln if score #crt ln matches 2 run function ln:ch01/sq/plateau_west
execute if score #ch ln matches 200.. if score #alive ln < #maxc ln if score #crt ln matches 3 run function ln:ch01/sq/shelf_south
execute as @e[tag=ln_fresh] run data merge entity @s {ForgeData:{ln_hunt:96}}
tag @e[tag=ln_fresh] remove ln_fresh
execute if score #ch ln matches 200.. run scoreboard players add #crt ln 1
execute if score #crt ln matches 4.. run scoreboard players set #crt ln 0
execute if score #ch ln matches 200.. run scoreboard players set #ch ln 0
