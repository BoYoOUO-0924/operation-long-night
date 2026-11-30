# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players set #fox ln 2
kill @e[tag=c2_foxbtn]
kill @e[tag=c2_foxlbl]
fill 42 86 1274 43 90 1274 air replace barrier
kill @e[tag=c2_rubble]
particle minecraft:block cobbled_deepslate 42.9 88.5 1274.4 1 0.6 0.4 0 50 force @a
playsound minecraft:block.deepslate.break master @a 42.9 88 1274.4 1.5 0.7
lnhud anim @e[tag=ln_fox] stop
execute as @e[tag=ln_fox] run data merge entity @s {NoAI:0b}
tp @e[tag=ln_tank] 42.5 88 1271.0
function ln:ch02/evdlg/evt_fox_tank
