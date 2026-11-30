# 由 tools/build_ch02.py 自動產生，請勿手動修改
execute as @a[tag=c2_op] run function ln:ch02/seat_off
function ln:ch02/to_roof
execute if score #ph ln matches 2 if score #ci ln matches 1 run function ln:ch02/fire1
execute if score #ph ln matches 2 if score #ci ln matches 2 run function ln:ch02/fire2
execute if score #ph ln matches 2 if score #ci ln matches 3 run function ln:ch02/fire3
execute if score #ph ln matches 3 run scoreboard players set #pt ln 500
execute if score #ph ln matches 1 run scoreboard players set #pt ln 0
function ln:ch02/sniper
