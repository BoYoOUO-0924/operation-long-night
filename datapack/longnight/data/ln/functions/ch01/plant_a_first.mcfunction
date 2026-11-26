# 由 tools/build_ch01.py 自動產生，請勿手動修改
scoreboard players set #pa ln 1
function ln:ch01/evdlg/evt_plant_a
scoreboard players set #callout ln 1
function ln:ch01/sq/plateau_north
execute as @e[tag=ln_fresh] run data merge entity @s {ForgeData:{ln_wp:[I;28,129,1290],ln_wpr:4,ln_hunt:48}}
tag @e[tag=ln_fresh] remove ln_fresh
function ln:ch01/truck
