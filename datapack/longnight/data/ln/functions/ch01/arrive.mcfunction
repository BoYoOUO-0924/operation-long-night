# 由 tools/build_ch01.py 自動產生，請勿手動修改
scoreboard players set #stage ln 6
scoreboard players set #t ln 0
kill @e[tag=ln_enemy]
kill @e[tag=c1_rock]
kill @e[tag=c1_rockm]
bossbar set ln:obj visible false
function ln:ch01/evdlg/arrive
schedule function ln:ch01/outro 50t replace
