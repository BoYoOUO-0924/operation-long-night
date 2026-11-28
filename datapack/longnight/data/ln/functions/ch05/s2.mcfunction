# 由 tools/build_level.py 自動產生，請勿手動修改
execute if score #parts ln matches 0 run function ln:ch05/dlg/arrival
execute if score #t ln matches 600 run function ln:ch05/allies_snap
execute if score #parts ln matches 0 if score #t ln matches 600.. run particle minecraft:happy_villager 128 137 967 0.3 0.3 0.3 0 2 force @a
execute if score #parts ln matches 0 if score #t ln matches 40.. if block 128 137 967 minecraft:stone_button[powered=true] run function ln:ch05/got_parts
execute if score #parts ln matches 1 positioned 93 136 961 if entity @a[gamemode=adventure,distance=..5] run function ln:ch05/to_s3
