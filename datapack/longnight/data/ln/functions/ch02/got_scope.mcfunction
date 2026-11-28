# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players set #scope ln 1
give @a[gamemode=adventure] minecraft:spyglass
function ln:ch02/evdlg/evt_scope
bossbar set ln:obj name {"text": "目標：用望遠鏡標記三個能量源（西南邊的雪山）", "font": "lnai:ui"}
bossbar set ln:obj color yellow
lnhud waypoint @a clear
summon text_display -11.5 158 1428.5 {Tags:["ln","c2_zone"],billboard:"center",see_through:1b,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[10f,10f,10f]},brightness:{sky:15,block:15},background:1711276032,view_range:8f,text:'{"text": "◇ 能量反應", "color": "#7FD8FF", "font": "lnai:ui"}'}
summon text_display -13.5 182 1450.5 {Tags:["ln","c2_zone"],billboard:"center",see_through:1b,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[10f,10f,10f]},brightness:{sky:15,block:15},background:1711276032,view_range:8f,text:'{"text": "◇ 能量反應", "color": "#7FD8FF", "font": "lnai:ui"}'}
summon text_display -18.5 160 1418.5 {Tags:["ln","c2_zone"],billboard:"center",see_through:1b,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[10f,10f,10f]},brightness:{sky:15,block:15},background:1711276032,view_range:8f,text:'{"text": "◇ 能量反應", "color": "#7FD8FF", "font": "lnai:ui"}'}
summon marker -11.5 158 1428.5 {Tags:["ln","c2_zone"]}
summon marker -13.5 182 1450.5 {Tags:["ln","c2_zone"]}
summon marker -18.5 160 1418.5 {Tags:["ln","c2_zone"]}
