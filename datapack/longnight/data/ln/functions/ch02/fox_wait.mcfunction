# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players add #fx ln 1
execute as @e[tag=c2_foxbtn] if data entity @s interaction run function ln:ch02/fox_up
execute if score #fx ln matches 160.. run function ln:ch02/fox_tank
