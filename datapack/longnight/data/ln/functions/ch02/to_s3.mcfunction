# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players set #stage ln 3
scoreboard players set #t ln 0
kill @e[tag=ln_enemy]
kill @e[tag=c2_zone]
kill @e[tag=c2_hintglow]
tag @a remove ln_scope
lnhud cutscene @a ln:ch02_reveal
lnhud music @a ch05_suspense 40
