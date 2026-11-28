# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players set #rep ln 0
scoreboard players set #fixed ln 1
kill @e[tag=c2_boxbtn]
kill @e[tag=c2_boxlbl]
kill @e[tag=c2_sab]
particle minecraft:electric_spark 45 95 1254 0.5 1 0.5 0.4 60 force @a
playsound minecraft:block.beacon.activate master @a 45 95 1254 2 1.2
title @a actionbar {"text": "線路接通", "color": "#7FD8FF", "font": "lnai:ui"}
function ln:ch02/evdlg/evt_fixed
schedule function ln:ch02/to_s2 300t replace
