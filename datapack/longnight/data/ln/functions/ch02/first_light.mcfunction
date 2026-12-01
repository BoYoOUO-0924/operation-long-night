# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players set #lit ln 1
function ln:ch02/wave
execute if score #pt ln matches ..299 run scoreboard players set #pt ln 300
title @a[tag=c2_op] actionbar {"text": "先找到巨砲：砲管上方發藍光的瞄準鏡頭", "color": "#F0E0A0", "font": "lnai:ui"}
