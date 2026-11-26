# 由 tools/build_ch01.py 自動產生，請勿手動修改
scoreboard players set #ra ln 1
scoreboard players set #fa ln 500
scoreboard players set #da ln 0
kill @e[tag=c1_lbla]
playsound minecraft:block.note_block.bit master @a 28 129 1290 2 1.6
execute if score #pa ln matches 1 run title @a actionbar {"text": "北崖雷達：C4 重新裝好了", "color": "#F0A040", "font": "lnai:ui"}
execute if score #pa ln matches 0 run function ln:ch01/plant_a_first
function ln:ch01/sapper_a
summon block_display 28.3 130 1290.3 {Tags:["ln","c1_c4vis_a"],block_state:{Name:"minecraft:tnt"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.4f,0.3f,0.4f]},brightness:{sky:15,block:15}}
