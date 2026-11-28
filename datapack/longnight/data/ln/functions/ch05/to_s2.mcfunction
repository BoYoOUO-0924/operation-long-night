# 由 tools/build_level.py 自動產生，請勿手動修改
scoreboard players set #stage ln 2
scoreboard players set #t ln 0
scoreboard players set #parts ln 0
data merge entity @e[tag=ln_officer,limit=1] {NoAI:0b}
function ln:ch05/allies_walk
spawnpoint @a 104 136 965
effect clear @a slowness
bossbar set ln:obj name {"text": "目標：在車庫找到零件箱", "font": "lnai:ui"}
bossbar set ln:obj color yellow
