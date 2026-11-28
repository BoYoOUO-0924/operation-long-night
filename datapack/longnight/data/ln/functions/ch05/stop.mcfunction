# 由 tools/build_level.py 自動產生，請勿手動修改
function ln:ch05/cleanup
gamemode creative @a
scoreboard players set #inch ln 0
tellraw @a {"text": "[長夜] 已中止關卡。", "color": "red", "font": "lnai:ui"}
