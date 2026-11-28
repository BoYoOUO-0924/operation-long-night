# 由 tools/build_level.py 自動產生，請勿手動修改
scoreboard players set #tp ln 0
execute as @e[tag=ln_techgun,tag=!ln_mggun] run ride @s dismount
execute as @e[tag=ln_techgun,tag=!ln_mggun] run data merge entity @s {ForgeData:{ln_wp:[I;132,136,961],ln_wpr:3,ln_hunt:64}}
effect give @e[tag=ln_mggun] glowing infinite 0 true
scoreboard players set #mg ln 1
function ln:ch05/evdlg/mg_spotter
