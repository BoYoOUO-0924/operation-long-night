# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players set #fox ln 1
scoreboard players set #fx ln 0
particle minecraft:explosion 42.5 89 1276.5 1 1 1 0 3 force @a
playsound lnai:sfx.boom master @a 42.5 88 1272.5 4 0.8
tp @e[tag=ln_fox] 42.5 88 1272.5 90 0
execute as @e[tag=ln_fox] run data merge entity @s {NoAI:1b}
lnhud anim @e[tag=ln_fox] sit_pilot
particle minecraft:electric_spark 42.5 88 1272.5 0.3 0.3 0.3 0.3 40 force @a
fill 42 86 1274 43 90 1274 barrier replace air
summon interaction 42.5 88 1272.5 {Tags:["ln","c2_foxbtn"],width:1.6f,height:1.6f,response:1b}
summon text_display 42.5 89.8 1272.5 {Tags:["ln","c2_foxlbl"],billboard:"center",see_through:1b,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[2.0f,2.0f,2.0f]},brightness:{sky:15,block:15},background:1711276032,view_range:8f,text:'{"text": "扶起狐狸（右鍵）", "color": "#8CE08C", "font": "lnai:ui"}'}
function ln:ch02/evdlg/evt_fox_down
