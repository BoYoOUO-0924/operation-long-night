# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players set #mk_crack ln 99
scoreboard players add #marks ln 1
summon block_display -26.5 151.5 1408.5 {Tags:["ln","c2_pillar"],Rotation:[0.0f,0.0f],view_range:16f,brightness:{sky:15,block:15},block_state:{Name:"minecraft:light_blue_stained_glass"},Glowing:1b,glow_color_override:6737151,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.6f,0f,-0.6f],scale:[1.2f,70f,1.2f]}}
particle minecraft:end_rod -26.5 154.5 1408.5 0.5 4 0.5 0.05 60 force @a
execute as @a at @s run playsound minecraft:block.beacon.power_select master @s ~ ~ ~ 1 1.4
title @a actionbar {"text": "已標記", "color": "#7FD8FF", "font": "lnai:ui"}
execute if score #marks ln matches 1 run function ln:ch02/evdlg/evt_mark1
execute if score #marks ln matches 2 run function ln:ch02/evdlg/evt_mark2
execute if score #marks ln matches 3 run function ln:ch02/evdlg/evt_mark3
execute if score #marks ln matches 3 run schedule function ln:ch02/to_s3 60t replace
