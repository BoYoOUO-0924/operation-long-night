# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players set #stage ln 4
scoreboard players set #t ln 0
scoreboard players set #ph ln 1
scoreboard players set #ci ln 0
scoreboard players set #lit ln 0
scoreboard players set #lvl ln 0
scoreboard players set #extra ln 0
scoreboard players set #pt ln 0
function ln:ch02/set_max
bossbar set ln:obj visible true
bossbar set ln:obj name {"text": "目標：用屋頂的探照燈照瞎巨砲的瞄準器", "font": "lnai:ui"}
bossbar set ln:obj color blue
lnhud waypoint @a 21.5 116 1267.5
summon interaction 21.5 116 1267.5 {Tags:["ln","c2_seatbtn"],width:1.2f,height:2.0f,response:1b}
summon text_display 21.5 118.4 1267.5 {Tags:["ln","c2_seatlbl"],billboard:"center",see_through:1b,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[2.0f,2.0f,2.0f]},brightness:{sky:15,block:15},background:1711276032,view_range:8f,text:'{"text": "探照燈（右鍵操作）", "color": "#F0E0A0", "font": "lnai:ui"}'}
lnhud music @a ch02_funeral 40
function ln:ch02/to_roof
function ln:ch02/gun_red
