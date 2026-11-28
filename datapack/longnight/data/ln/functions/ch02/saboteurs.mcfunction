# 由 tools/build_ch02.py 自動產生，請勿手動修改
summon tacznpcs:npc 43.5 95 1256.5 {template:"red_assault",PersistenceRequired:1b,Tags:["ln","ln_enemy","ln_dress","c2_sab","ln_new"],ForgeData:{ln_side:"red",ln_slot:0,ln_hunt:20,ln_wp:[I;43,95,1256],ln_wpr:2}}
summon tacznpcs:npc 41.5 95 1254.5 {template:"red_support",PersistenceRequired:1b,Tags:["ln","ln_enemy","ln_dress","c2_sab","ln_new"],ForgeData:{ln_side:"red",ln_slot:1,ln_hunt:20,ln_wp:[I;41,95,1254],ln_wpr:2}}
summon tacznpcs:npc 42.5 93 1261.5 {template:"red_cqb",PersistenceRequired:1b,Tags:["ln","ln_enemy","ln_dress","c2_sab","ln_new"],ForgeData:{ln_side:"red",ln_slot:2,ln_hunt:20,ln_wp:[I;42,93,1261],ln_wpr:2}}
execute if score #players ln matches 3.. run summon tacznpcs:npc 43.5 91 1265.5 {template:"red_assault",PersistenceRequired:1b,Tags:["ln","ln_enemy","ln_dress","c2_sab","ln_new"],ForgeData:{ln_side:"red",ln_slot:3,ln_hunt:20,ln_wp:[I;43,91,1265],ln_wpr:2}}
team join ln_red @e[tag=ln_new]
tag @e[tag=ln_new] remove ln_new
schedule function ln:ch05/dress 2t replace
