# 由 tools/build_ch01.py 自動產生，請勿手動修改
scoreboard players set #gb ln 1
kill @e[tag=c1_lblb]
summon text_display 22.5 129.4 1324.5 {Tags:["ln","c1_lblb"],billboard:"center",see_through:1b,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[2.5f,2.5f,2.5f]},brightness:{sky:15,block:15},background:1711276032,text:'{"text": "中央雷達：安裝 C4（右鍵）", "color": "#F0A040", "font": "lnai:ui"}'}
playsound minecraft:block.note_block.chime master @a 22 127 1324 2 1.2
function ln:ch01/evdlg/evt_b_clear
