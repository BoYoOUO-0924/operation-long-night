# 由 tools/build_ch01.py 自動產生，請勿手動修改
execute positioned 101 126 1462 as @e[tag=ln_enemy,tag=!c1_garb,tag=!c1_sniper,tag=!c1_sapper,sort=nearest,limit=1] run tag @s add c1_sapper_new
execute as @e[tag=c1_sapper_new] run data merge entity @s {ForgeData:{ln_rush:1b,ln_hunt:0,ln_speed:1.5f,ln_wp:[I;101,126,1462],ln_wpr:1}}
effect give @e[tag=c1_sapper_new] glowing infinite 0 true
tag @e[tag=c1_sapper_new] add c1_sapper
tag @e[tag=c1_sapper_new] remove c1_sapper_new
