# 由 tools/build_ch02.py 自動產生，請勿手動修改
execute as @e[tag=c2_seatbtn] if data entity @s interaction run function ln:ch02/seat_click
execute as @a[tag=c2_op] run tp @s 21.5 115 1267.5
execute as @a[tag=c2_op] at @s anchored eyes run tp @e[tag=c2_beam] ^ ^-0.3 ^0.8 ~ ~
execute as @a[tag=c2_op,scores={ln_snk=1..}] run function ln:ch02/seat_off
execute as @a[tag=c2_op,scores={ln_dmg=1..}] run function ln:ch02/seat_off
execute as @a[tag=c2_op] run title @s actionbar {"text": "探照燈：光束跟著視線　對準巨砲的瞄準器（發藍光）　可以用望遠鏡放大　蹲下離開", "color": "#F0E0A0", "font": "lnai:ui"}
scoreboard players set @a ln_snk 0
scoreboard players set @a ln_dmg 0
execute unless entity @a[tag=c2_op] as @e[tag=c2_beam] run tp @s 21.5 116.5 1268.5 200 -25
