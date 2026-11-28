# 由 tools/build_ch02.py 自動產生，請勿手動修改
execute if score #alive ln < #max ln run summon tacznpcs:npc 10 112 1290 {template:"red_assault",PersistenceRequired:1b,Tags:["ln","ln_enemy","ln_dress","c2_e","ln_new"],ForgeData:{ln_side:"red",ln_slot:0,ln_hunt:40,ln_wp:[I;26,111,1266],ln_wpr:3}}
execute if score #alive ln < #max ln run summon tacznpcs:npc 10 112 1290 {template:"red_support",PersistenceRequired:1b,Tags:["ln","ln_enemy","ln_dress","c2_e","ln_new"],ForgeData:{ln_side:"red",ln_slot:1,ln_hunt:40,ln_wp:[I;26,111,1266],ln_wpr:3}}
execute if score #extra ln matches 1.. if score #alive ln < #max ln run summon tacznpcs:npc 10 112 1290 {template:"red_cqb",PersistenceRequired:1b,Tags:["ln","ln_enemy","ln_dress","c2_e","ln_new"],ForgeData:{ln_side:"red",ln_slot:2,ln_hunt:40,ln_wp:[I;26,111,1266],ln_wpr:3}}
spreadplayers 10 1290 1 4 false @e[tag=ln_new]
team join ln_red @e[tag=ln_new]
tag @e[tag=ln_new] remove ln_new
schedule function ln:ch05/dress 2t replace
execute store result score #alive ln if entity @e[tag=ln_enemy]
