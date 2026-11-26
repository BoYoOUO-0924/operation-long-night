# 由 tools/build_ch01.py 自動產生，請勿手動修改
scoreboard players set #rc ln 0
scoreboard players set #dc ln 0
scoreboard players set #fc ln 400
kill @e[tag=c1_c4vis_c]
function ln:ch01/unsap
summon text_display 101.5 128.4 1462.5 {Tags:["ln","c1_lblc"],billboard:"center",see_through:1b,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[2.5f,2.5f,2.5f]},brightness:{sky:15,block:15},background:1711276032,text:'{"text": "燈塔雷達：重新安裝 C4（右鍵）", "color": "#FF7050", "font": "lnai:ui"}'}
particle minecraft:electric_spark 101.5 127 1462.5 0.4 0.4 0.4 0.3 40 force @a
playsound minecraft:block.beacon.deactivate master @a 101 126 1462 3 1.4
title @a actionbar {"text": "燈塔雷達的 C4 被拆掉了！回去重裝", "color": "#FF5050", "font": "lnai:ui"}
function ln:ch01/evdlg/evt_defused
