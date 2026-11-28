# 由 tools/build_level.py 自動產生，請勿手動修改
tellraw @a {"text": "", "font": "lnai:ui", "extra": [{"text": "▶ 目標：", "color": "yellow", "bold": true}, {"text": "把零件拿到西側的無線電室, 交給狐狸。", "color": "white"}]}
lnhud objective @a 把零件拿到西側的無線電室, 交給狐狸。
execute as @a at @s run playsound lnai:sfx.objective master @s ~ ~ ~ 0.8 1
lnhud waypoint @a 93 136 961
