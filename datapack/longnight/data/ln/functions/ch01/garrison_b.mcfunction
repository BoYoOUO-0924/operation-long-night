# 由 tools/build_ch01.py 自動產生，請勿手動修改
kill @e[tag=c1_garb]
scoreboard players set #gb ln 0
summon tacznpcs:npc 16 128 1316 {template:"red_support",PersistenceRequired:1b,Tags:["ln","ln_enemy","c1_garb","ln_dress"],ForgeData:{ln_side:"red",ln_hunt:20,ln_wp:[I;16,128,1316],ln_wpr:1}}
summon tacznpcs:npc 22 126 1316 {template:"red_assault",PersistenceRequired:1b,Tags:["ln","ln_enemy","c1_garb","ln_dress"],ForgeData:{ln_side:"red",ln_hunt:20,ln_wp:[I;22,126,1316],ln_wpr:3}}
summon tacznpcs:npc 28 127 1322 {template:"red_cqb",PersistenceRequired:1b,Tags:["ln","ln_enemy","c1_garb","ln_dress"],ForgeData:{ln_side:"red",ln_hunt:20,ln_wp:[I;28,127,1322],ln_wpr:3}}
summon tacznpcs:npc 22 127 1329 {template:"red_assault",PersistenceRequired:1b,Tags:["ln","ln_enemy","c1_garb","ln_dress"],ForgeData:{ln_side:"red",ln_hunt:20,ln_wp:[I;22,127,1329],ln_wpr:3}}
execute if score #players ln matches 2.. run summon tacznpcs:npc 17 126 1326 {template:"red_cqb",PersistenceRequired:1b,Tags:["ln","ln_enemy","c1_garb","ln_dress"],ForgeData:{ln_side:"red",ln_hunt:20,ln_wp:[I;17,126,1326],ln_wpr:3}}
execute if score #players ln matches 3.. run summon tacznpcs:npc 27 127 1328 {template:"red_assault",PersistenceRequired:1b,Tags:["ln","ln_enemy","c1_garb","ln_dress"],ForgeData:{ln_side:"red",ln_hunt:20,ln_wp:[I;27,127,1328],ln_wpr:3}}
team join ln_red @e[tag=c1_garb]
schedule function ln:ch05/dress 2t replace
