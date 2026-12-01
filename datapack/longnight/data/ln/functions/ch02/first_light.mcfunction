# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players set #lit ln 1
function ln:ch02/wave
lnhud waypoint @a -11.5 167 1432.5
execute if score #pt ln matches ..299 run scoreboard players set #pt ln 300
