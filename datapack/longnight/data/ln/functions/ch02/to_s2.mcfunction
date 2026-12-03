# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players set #stage ln 2
scoreboard players set #t ln 0
function ln:ch02/to_roof
scoreboard players set #scope ln 1
item replace entity @a[gamemode=adventure] hotbar.5 with minecraft:spyglass
function ln:ch02/evdlg/evt_scope
bossbar set ln:obj name {"text": "目標：用望遠鏡標記三個能量源（西南邊雪山的北坡）", "font": "lnai:ui"}
bossbar set ln:obj color yellow
lnhud waypoint @a clear
summon text_display -8.5 148 1423.5 {Tags:["ln","c2_zone"],billboard:"center",see_through:1b,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[10f,10f,10f]},brightness:{sky:15,block:15},background:1711276032,view_range:8f,text:'{"text": "◇ 能量反應", "color": "#7FD8FF", "font": "lnai:ui"}'}
summon text_display -17.5 187 1453.5 {Tags:["ln","c2_zone"],billboard:"center",see_through:1b,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[10f,10f,10f]},brightness:{sky:15,block:15},background:1711276032,view_range:8f,text:'{"text": "◇ 能量反應", "color": "#7FD8FF", "font": "lnai:ui"}'}
summon text_display -14.5 156 1423.5 {Tags:["ln","c2_zone"],billboard:"center",see_through:1b,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[10f,10f,10f]},brightness:{sky:15,block:15},background:1711276032,view_range:8f,text:'{"text": "◇ 能量反應", "color": "#7FD8FF", "font": "lnai:ui"}'}
summon marker -8.5 148 1423.5 {Tags:["ln","c2_zone"]}
summon marker -17.5 187 1453.5 {Tags:["ln","c2_zone"]}
summon marker -14.5 156 1423.5 {Tags:["ln","c2_zone"]}
summon marker -17.5 165.5 1438.5 {Tags:["ln","c2_clue","c2_clue_vent"]}
summon marker -5.5 158.5 1444.5 {Tags:["ln","c2_clue","c2_clue_cable"]}
summon marker -26.5 154.5 1408.5 {Tags:["ln","c2_clue","c2_clue_crack"]}
scoreboard players set #mk_vent ln 0
scoreboard players set #mk_cable ln 0
scoreboard players set #mk_crack ln 0
scoreboard players set #marks ln 0
scoreboard players set #st ln 0
