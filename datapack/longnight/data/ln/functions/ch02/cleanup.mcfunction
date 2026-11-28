# 由 tools/build_ch02.py 自動產生，請勿手動修改
kill @e[tag=ln]
lnhud music @a stop 60
lnhud ambient @a stop 60
scoreboard players set #stage ln 0
scoreboard players set #run ln 0
bossbar set ln:obj visible false
effect clear @a
tag @a remove c2_op
clear @a minecraft:spyglass
lnhud objective @a
lnhud waypoint @a clear
gamerule naturalRegeneration true
schedule clear ln:ch02/to_lobby
schedule clear ln:ch02/outro
