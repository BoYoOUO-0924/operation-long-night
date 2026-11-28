# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players set #stage ln 2
scoreboard players set #t ln 0
bossbar set ln:obj name {"text": "目標：回到觀測站", "font": "lnai:ui"}
bossbar set ln:obj color yellow
lnhud waypoint @a 26.5 111 1266.5
summon marker -17.5 165.5 1438.5 {Tags:["ln","c2_clue","c2_clue_vent"]}
summon marker -5.5 158.5 1444.5 {Tags:["ln","c2_clue","c2_clue_cable"]}
summon marker -26.5 154.5 1408.5 {Tags:["ln","c2_clue","c2_clue_crack"]}
scoreboard players set #mk_vent ln 0
scoreboard players set #mk_cable ln 0
scoreboard players set #mk_crack ln 0
scoreboard players set #marks ln 0
scoreboard players set #st ln 0
