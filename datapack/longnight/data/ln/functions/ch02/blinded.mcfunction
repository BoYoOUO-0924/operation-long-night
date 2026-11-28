# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players set #blinded ln 1
execute as @e[tag=c2_lens] at @s run particle minecraft:flash ~ ~ ~ 0 0 0 0 1 force @a
execute as @e[tag=c2_lens] at @s run particle minecraft:large_smoke ~ ~ ~ 1 1 1 0.05 40 force @a
execute as @e[tag=c2_lensface] run data merge entity @s {block_state:{Name:"minecraft:white_stained_glass"}}
execute as @a at @s run playsound minecraft:block.glass.break master @s ~ ~ ~ 1 0.6
title @a actionbar {"text": "瞄準器被照瞎了！", "color": "#FFF0A0", "font": "lnai:ui"}
