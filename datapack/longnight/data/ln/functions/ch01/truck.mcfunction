# 由 tools/build_ch01.py 自動產生，請勿手動修改
summon superbwarfare:sodayo_pick_up_hmg 6 120 1334 {Rotation:[-150f,0f],Tags:["ln","c1_tech"]}
summon tacznpcs:npc 6 122 1334 {template:"red_support",PersistenceRequired:1b,Tags:["ln","ln_enemy","c1_techgun","ln_dress"],ForgeData:{ln_side:"red",ln_hunt:64}}
summon tacznpcs:npc 6 122 1334 {template:"red_assault",PersistenceRequired:1b,Tags:["ln","ln_enemy","c1_techgun","ln_dress"],ForgeData:{ln_side:"red",ln_hunt:64}}
execute as @e[tag=c1_techgun] run ride @s mount @e[tag=c1_tech,limit=1]
team join ln_red @e[tag=c1_techgun]
schedule function ln:ch05/dress 2t replace
scoreboard players set #c1tp ln 1
scoreboard players set #c1tpt ln 0
scoreboard players set #mort ln 5
scoreboard players set #mt ln 0
