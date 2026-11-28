# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players set #stage ln 5
scoreboard players set #t ln 0
kill @e[tag=ln_enemy]
execute as @a[tag=c2_op] run function ln:ch02/seat_off
kill @e[tag=c2_seatbtn]
kill @e[tag=c2_seatlbl]
bossbar set ln:obj visible false
lnhud waypoint @a clear
lnhud cutscene @a ln:ch02_barrage
lnhud music @a ch05_after 40
execute as @e[tag=c2_pivot] at @s run summon block_display ~ ~ ~ {Tags:["ln","c2_gun","c2_shutter"],Rotation:[-98.7f,0.0f],view_range:12f,brightness:{sky:6,block:6},block_state:{Name:"minecraft:iron_block"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-2.0f,14.2f,0.9f],scale:[4.0f,3.6f,0.6f]}}
