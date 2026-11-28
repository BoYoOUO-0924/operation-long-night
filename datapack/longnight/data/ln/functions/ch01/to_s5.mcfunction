# 由 tools/build_ch01.py 自動產生，請勿手動修改
scoreboard players set #stage ln 5
scoreboard players set #t ln 0
scoreboard players set #endt ln 0
scoreboard players set #tr ln 2000
scoreboard players set #ch ln 0
scoreboard players set #crt ln 0
scoreboard players set #rk ln 0
scoreboard players set #c30 ln 0
execute store result score #players ln if entity @a[gamemode=adventure]
execute if score #players ln matches ..0 run scoreboard players set #players ln 1
scoreboard players operation #maxc ln = #players ln
scoreboard players set #k ln 2
scoreboard players operation #maxc ln *= #k ln
scoreboard players add #maxc ln 3
bossbar set ln:obj name {"text": "目標：撤到北邊的懸崖觀測站", "font": "lnai:ui"}
bossbar set ln:obj color red
bossbar set ln:obj max 2000
bossbar set ln:obj value 2000
lnhud music @a ch05_suspense 80
