# 由 tools/build_ch02.py 自動產生，請勿手動修改
function ln:ch02/cleanup
gamemode creative @a
scoreboard players set #inch ln 0
tellraw @a {"text": "[長夜] 已中止第二章。", "color": "red", "font": "lnai:ui"}
