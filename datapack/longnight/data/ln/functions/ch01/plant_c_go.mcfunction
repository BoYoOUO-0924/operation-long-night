# 由 tools/build_ch01.py 自動產生，請勿手動修改
scoreboard players set #rc ln 1
scoreboard players set #fc ln 400
scoreboard players set #dc ln 0
kill @e[tag=c1_lblc]
playsound minecraft:block.note_block.bit master @a 101 126 1462 2 1.6
execute if score #pc ln matches 1 run title @a actionbar {"text": "燈塔雷達：C4 重新裝好了", "color": "#F0A040", "font": "lnai:ui"}
execute if score #pc ln matches 0 run function ln:ch01/plant_c_first
function ln:ch01/sapper_c
summon block_display 101.3 127 1462.3 {Tags:["ln","c1_c4vis_c"],block_state:{Name:"minecraft:tnt"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.4f,0.3f,0.4f]},brightness:{sky:15,block:15}}
