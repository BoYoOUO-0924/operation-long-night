# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players operation #tm ln = #t ln
scoreboard players set #k ln 120
scoreboard players operation #tm ln %= #k ln
particle minecraft:campfire_cosy_smoke -17.5 165.5 1438.5 1.4 0.6 0.2 0.03 3 force @a
particle minecraft:electric_spark -5.5 158.5 1444.5 0.4 0.4 0.4 0.2 3 force @a
execute if score #tm ln matches 0 run summon block_display -26.5 152.0 1408.5 {Tags:["ln","c2_crackglow"],brightness:{sky:15,block:15},view_range:12f,block_state:{Name:"minecraft:light_blue_stained_glass"},Glowing:1b,glow_color_override:6737151,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.6f,0f,-0.6f],scale:[1.2f,5.2f,1.2f]}}
execute if score #tm ln matches 0 run particle minecraft:electric_spark -26.5 154.5 1408.5 0.5 2 0.5 0.4 40 force @a
execute if score #tm ln matches 30 run kill @e[tag=c2_crackglow]
