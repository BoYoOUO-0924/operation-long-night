# 由 tools/build_ch02.py 自動產生，請勿手動修改
function ln:ch02/dlg/funeral
function ln:ch02/embers
function ln:ch02/light
execute if score #t ln matches ..100 run function ln:ch02/shield
execute if score #t ln matches 100 run kill @e[tag=c2_shield]
execute if score #ph ln matches 0 if score #t ln matches 400.. run scoreboard players set #ph ln 1
execute if score #ph ln matches 1 run scoreboard players add #pt ln 1
execute if score #ph ln matches 1 if score #lit ln matches 1 run function ln:ch02/charge1_go
execute if score #ph ln matches 1 if score #pt ln matches 500.. run function ln:ch02/charge1_go
execute if score #ph ln matches 2 if score #ci ln matches 1 run function ln:ch02/charge1
execute if score #ph ln matches 2 if score #ci ln matches 2 run function ln:ch02/charge2
execute if score #ph ln matches 2 if score #ci ln matches 3 run function ln:ch02/charge3
execute if score #ph ln matches 3 run function ln:ch02/gap
execute if score #lit ln matches 0 if entity @a[tag=c2_op] run function ln:ch02/first_light
