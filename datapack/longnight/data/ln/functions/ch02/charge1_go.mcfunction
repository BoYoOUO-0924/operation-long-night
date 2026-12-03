# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players set #ph ln 2
scoreboard players set #ci ln 1
scoreboard players set #pt ln 0
scoreboard players set #bl ln 0
scoreboard players set #blinded ln 0
bossbar set ln:obj max 240
bossbar set ln:obj value 0
bossbar set ln:obj name {"text": "", "font": "lnai:ui", "extra": [{"text": "巨砲充能中　目標：勇氣號　", "color": "#7FD8FF"}]}
bossbar set ln:obj color blue
execute as @a at @s run playsound minecraft:entity.warden.sonic_charge master @s ~ ~ ~ 1.5 0.5
lnhud tint @a 5060A0FF 30 flash
function ln:ch02/evdlg/evt_charge1
lnhud waypoint @a -11.5 167 1432.5
scoreboard players set #sn ln -20
execute unless entity @a[tag=c2_op] run function ln:ch02/evdlg/evt_nolight
execute as @e[tag=c2_glow] run data merge entity @s {block_state:{Name:"minecraft:sea_lantern"}}
function ln:ch02/gun_lens_on
