# 由 tools/build_ch02.py 自動產生，請勿手動修改
function ln:ch02/dlg/s1
function ln:ch02/embers
execute if score #t ln matches 60 as @a at @s run playsound lnai:sfx.scanner_pulse master @s ~ ~ ~ 0.7 1
execute if score #t ln matches 60 run effect give @e[tag=c2_sab] glowing 8 0 true
execute if score #t ln matches 60 run particle minecraft:electric_spark 45 95 1254 0.6 1 0.6 0.3 80 force @a
execute if score #nearbox ln matches 0 positioned 45 95 1254 if entity @a[gamemode=adventure,distance=..22] run function ln:ch02/near_box
execute if score #t ln matches 1200 if score #fixed ln matches 0 run function ln:ch02/evdlg/evt_s1_hint
execute as @e[tag=c2_boxbtn] if data entity @s interaction run function ln:ch02/box_click
execute if score #rep ln matches 1.. run function ln:ch02/repair
