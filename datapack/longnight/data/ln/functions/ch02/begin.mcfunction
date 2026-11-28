# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players set #stage ln 1
scoreboard players set #t ln 0
bossbar set ln:obj visible true
bossbar set ln:obj name {"text": "目標：修好被切斷的接線箱", "font": "lnai:ui"}
bossbar set ln:obj color yellow
bossbar set ln:obj max 1
bossbar set ln:obj value 1
function ln:ch02/set_max
scoreboard players set #rep ln 0
scoreboard players set #fixed ln 0
scoreboard players set #nearbox ln 0
lnhud waypoint @a 45 95 1254
summon interaction 45.5 95 1254.5 {Tags:["ln","c2_boxbtn"],width:1.4f,height:1.8f,response:1b}
summon text_display 45.5 97.2 1254.5 {Tags:["ln","c2_boxlbl"],billboard:"center",see_through:1b,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[2.0f,2.0f,2.0f]},brightness:{sky:15,block:15},background:1711276032,view_range:8f,text:'{"text": "接線箱（右鍵修理）", "color": "#7FD8FF", "font": "lnai:ui"}'}
function ln:ch02/saboteurs
