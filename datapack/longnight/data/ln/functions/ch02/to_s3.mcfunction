# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players set #stage ln 3
scoreboard players set #t ln 0
kill @e[tag=ln_enemy]
kill @e[tag=c2_zone]
kill @e[tag=c2_hintglow]
kill @e[tag=c2_pillar]
tag @a remove ln_scope
tp @e[tag=c2_beam] 21.5 40 1268.5
tp @e[tag=c2_spot] 21.5 40 1268.5
lnhud cutscene @a ln:ch02_reveal
lnhud music @a ch02_reveal 40
