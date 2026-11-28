# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players add #pt ln 1
execute store result bossbar ln:obj value run scoreboard players get #pt ln
execute if score #pt ln matches 20 run function ln:ch02/wave
execute if score #pt ln matches 350 run function ln:ch02/wave
execute if score #ci ln matches 1 if score #pt ln matches 700.. run function ln:ch02/charge2_go
execute if score #ci ln matches 2 if score #pt ln matches 700.. run function ln:ch02/charge3_go
execute if score #ci ln matches 3 if score #pt ln matches 300.. run function ln:ch02/to_s5
