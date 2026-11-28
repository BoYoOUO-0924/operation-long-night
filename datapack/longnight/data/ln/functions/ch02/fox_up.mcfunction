# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players set #fox ln 2
kill @e[tag=c2_foxbtn]
kill @e[tag=c2_foxlbl]
lnhud anim @e[tag=ln_fox] stop
execute as @e[tag=ln_fox] run data merge entity @s {NoAI:0b}
function ln:ch02/evdlg/evt_fox_up
