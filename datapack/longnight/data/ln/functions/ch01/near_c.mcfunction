# 由 tools/build_ch01.py 自動產生，請勿手動修改
scoreboard players set #near_c ln 1
function ln:ch01/evdlg/evt_near_c
effect give @e[tag=c1_sniper] glowing infinite 0 true
execute as @a at @s run playsound lnai:sfx.scanner_pulse master @s ~ ~ ~ 0.5 1.3
