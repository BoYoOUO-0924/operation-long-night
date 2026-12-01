# 由 tools/build_ch01.py 自動產生，請勿手動修改
scoreboard players add #t ln 1
execute if score #talk ln matches 1.. run scoreboard players remove #talk ln 1
execute if score #stage ln matches 1 run function ln:ch01/s1
execute if score #stage ln matches 2 run function ln:ch01/s2
execute if score #stage ln matches 3 run function ln:ch01/s3
execute if score #stage ln matches 4 run function ln:ch01/s4
execute if score #stage ln matches 5 run function ln:ch01/s5
execute if score #stage ln matches 9 run function ln:ch01/s9
