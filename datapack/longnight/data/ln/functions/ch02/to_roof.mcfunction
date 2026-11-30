# 由 tools/build_ch02.py 自動產生，請勿手動修改
tp @a[gamemode=adventure,scores={ln_pid=1}] 20.5 115 1264.5 13 -4
tp @a[gamemode=adventure,scores={ln_pid=2}] 23.5 115 1264.5 13 -4
tp @a[gamemode=adventure,scores={ln_pid=3}] 20.5 115 1268.5 13 -4
tp @a[gamemode=adventure,scores={ln_pid=4}] 23.5 115 1268.5 13 -4
execute as @a[gamemode=adventure] unless score @s ln_pid matches 1.. run tp @s 20.5 115 1264.5 13 -4
tp @e[tag=ln_baiya] 24.5 115 1266.5 13 0
tp @e[tag=ln_tank] 22.5 111 1270.5 13 0
tp @e[tag=ln_fox] 21.5 111 1265.5 180 0
