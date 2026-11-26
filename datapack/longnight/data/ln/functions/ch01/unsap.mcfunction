# 由 tools/build_ch01.py 自動產生，請勿手動修改
execute as @e[tag=c1_sapper] run data merge entity @s {ForgeData:{ln_rush:0b,ln_hunt:48,ln_speed:1.0f}}
effect clear @e[tag=c1_sapper] glowing
tag @e[tag=c1_sapper] remove c1_sapper
