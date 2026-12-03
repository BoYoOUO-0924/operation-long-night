# 由 tools/build_ch02.py 自動產生，請勿手動修改
function ln:ch05/cleanup
function ln:ch01/cleanup
function ln:ch02/cleanup
forceload add -48 1240 207 1470
execute positioned 0 0 0 run function ln:build/coast_battery
fill 28 129 1285 37 145 1295 air
fill 20 127 1317 29 141 1327 air
fill 98 131 1457 107 143 1467 air
fill 11 127 1320 17 132 1326 air
execute positioned 0 0 0 run function ln:build/ch02_set
execute positioned 0 0 0 run function ln:build/ch02_path
kill @e[type=item]
time set 18000
weather clear 1000000
scoreboard objectives add ln_snk minecraft.custom:minecraft.sneak_time
scoreboard objectives add ln_dmg minecraft.custom:minecraft.damage_taken
scoreboard objectives add ln_cp dummy
gamemode adventure @a
gamerule naturalRegeneration false
effect give @a instant_health 1 9 true
team join ln_blue @a
clear @a
function ln:ch01/loadout
tp @a 22.5 111 1266.5 180 0
spawnpoint @a 22 111 1266
function ln:ch02/spawn_allies
function ln:ch02/pids
function ln:ch02/fleet
function ln:ch02/gun_hidden
summon block_display 21.5 40 1268.5 {Tags:["ln","c2_spot"],Rotation:[0.0f,0.0f],view_range:16f,brightness:{sky:15,block:15},block_state:{Name:"minecraft:white_stained_glass"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-2.5f,-2.5f,0f],scale:[5f,5f,0.15f]}}
summon block_display 21.5 40 1268.5 {Tags:["ln","c2_beam"],Rotation:[30.0f,-10.0f],view_range:12f,brightness:{sky:15,block:15},block_state:{Name:"minecraft:white_stained_glass"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.35f,-0.35f,0f],scale:[0.7f,0.7f,20f]}}
summon block_display 21.5 40 1268.5 {Tags:["ln","c2_beam"],Rotation:[30.0f,-10.0f],view_range:12f,brightness:{sky:12,block:12},block_state:{Name:"minecraft:white_stained_glass"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.55f,-0.55f,20f],scale:[1.1f,1.1f,40f]}}
summon block_display 21.5 40 1268.5 {Tags:["ln","c2_beam"],Rotation:[30.0f,-10.0f],view_range:12f,brightness:{sky:9,block:9},block_state:{Name:"minecraft:light_gray_stained_glass"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.8f,-0.8f,60f],scale:[1.6f,1.6f,50f]}}
summon block_display 21.5 40 1268.5 {Tags:["ln","c2_beam"],Rotation:[30.0f,-10.0f],view_range:12f,brightness:{sky:6,block:6},block_state:{Name:"minecraft:light_gray_stained_glass"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-1.1f,-1.1f,110f],scale:[2.2f,2.2f,50f]}}
summon block_display 21.5 40 1268.5 {Tags:["ln","c2_beam"],Rotation:[30.0f,-10.0f],view_range:12f,brightness:{sky:4,block:4},block_state:{Name:"minecraft:gray_stained_glass"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-1.4f,-1.4f,160f],scale:[2.8f,2.8f,40f]}}
bossbar set ln:obj players @a
bossbar set ln:obj visible false
scoreboard players set #scope ln 0
scoreboard players set #esc ln 0
scoreboard players set #sk1 ln 0
scoreboard players set #sk2 ln 0
scoreboard players set #sk3 ln 0
scoreboard players set #sk4 ln 0
scoreboard players set #sk5 ln 0
scoreboard players set #ek1 ln 0
scoreboard players set #ek2 ln 0
scoreboard players set #ek3 ln 0
scoreboard players set #run ln 2
scoreboard players set #inch ln 1
scoreboard players set #stage ln 9
scoreboard players set #t ln 0
lnhud tint @a 00000000 30
lnhud cutscene @a ln:ch02_intro
lnhud music @a ch01_infil 60
