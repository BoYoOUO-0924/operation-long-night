# 由 tools/build_ch01.py 自動產生，請勿手動修改
scoreboard players set #c1tp ln 0
execute as @e[tag=c1_techgun] run ride @s dismount
execute as @e[tag=c1_techgun] run data merge entity @s {ForgeData:{ln_wp:[I;28,129,1290],ln_wpr:3,ln_hunt:64}}
function ln:ch01/evdlg/evt_truck_stop
