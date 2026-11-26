# 由 tools/build_ch01.py 自動產生，請勿手動修改
scoreboard players set #rb ln 1
scoreboard players set #fb ln 300
scoreboard players set #db ln 0
kill @e[tag=c1_lblb]
playsound minecraft:block.note_block.bit master @a 22 127 1324 2 1.6
execute if score #pb ln matches 1 run title @a actionbar {"text": "中央雷達：C4 重新裝好了", "color": "#F0A040", "font": "lnai:ui"}
execute if score #pb ln matches 0 run function ln:ch01/plant_b_first
function ln:ch01/sapper_b
summon block_display 22.3 128 1324.3 {Tags:["ln","c1_c4vis_b"],block_state:{Name:"minecraft:tnt"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.4f,0.3f,0.4f]},brightness:{sky:15,block:15}}
