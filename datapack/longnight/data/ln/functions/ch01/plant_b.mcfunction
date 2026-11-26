# 由 tools/build_ch01.py 自動產生，請勿手動修改
data remove entity @s interaction
execute if score #gb ln matches 0 run title @a actionbar {"text": "守軍還在！先清空中央陣地才能裝 C4", "color": "#E06050", "font": "lnai:ui"}
execute if score #gb ln matches 0 run playsound minecraft:block.note_block.bass master @a 22 127 1324 1.5 0.6
execute if score #rb ln matches 0 if score #gb ln matches 1 run function ln:ch01/plant_b_go
