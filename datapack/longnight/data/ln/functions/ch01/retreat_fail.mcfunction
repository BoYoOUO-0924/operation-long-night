# 由 tools/build_ch01.py 自動產生，請勿手動修改
kill @e[tag=ln_enemy]
kill @e[tag=c1_rock]
kill @e[tag=c1_rockm]
lnhud tint @a C0FFFFFF 30 flash
execute as @a at @s run playsound lnai:sfx.boom master @s ~ ~ ~ 2 0.5
clear @a[gamemode=adventure]
function ln:ch01/loadout
effect give @a[gamemode=adventure] instant_health 1 9 true
tellraw @a {"text": "[長夜] 補給已重新發放。", "color": "gray", "font": "lnai:ui"}
tp @a[gamemode=adventure] 22 127 1313
tp @e[tag=ln_ally] 22 127 1313
scoreboard players set #stage ln 5
scoreboard players set #t ln 0
scoreboard players set #t ln 1460
scoreboard players set #tr ln 1500
bossbar set ln:obj max 1500
scoreboard players set #ch ln 150
scoreboard players set #rk ln 0
scoreboard players set #c30 ln 0
lnhud waypoint @a 22 111 1266
function ln:ch01/evdlg/evt_retreat_fail
