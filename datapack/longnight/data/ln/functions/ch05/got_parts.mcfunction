# 由 tools/build_level.py 自動產生，請勿手動修改
scoreboard players set #parts ln 1
playsound minecraft:item.armor.equip_iron master @a 128 137 967 1.5 1.2
title @a actionbar {"text": "取得：掃描器備用零件", "color": "#8CC08C", "font": "lnai:ui"}
bossbar set ln:obj name {"text": "目標：把零件交給狐狸（西側無線電室）", "font": "lnai:ui"}
bossbar set ln:obj color yellow
function ln:ch05/evdlg/got_parts
