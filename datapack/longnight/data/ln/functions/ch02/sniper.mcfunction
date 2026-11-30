# 由 tools/build_ch02.py 自動產生，請勿手動修改
execute unless entity @e[tag=c2_sniper] run summon tacznpcs:npc 36 130 1284 {template:"red_sniper",PersistenceRequired:1b,Tags:["ln","ln_enemy","ln_dress","c2_sniper","ln_new"],ForgeData:{ln_side:"red",ln_slot:0,ln_hunt:96,ln_wp:[I;36,130,1284],ln_wpr:1}}
execute as @e[tag=c2_sniper,tag=ln_new] run data merge entity @s {NoAI:1b}
team join ln_red @e[tag=ln_new]
effect give @e[tag=ln_new] glowing infinite 0 true
tag @e[tag=ln_new] remove ln_new
schedule function ln:ch05/dress 2t replace
