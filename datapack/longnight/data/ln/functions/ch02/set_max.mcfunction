# 由 tools/build_ch02.py 自動產生，請勿手動修改
execute store result score #players ln if entity @a[gamemode=adventure]
execute if score #players ln matches ..0 run scoreboard players set #players ln 1
scoreboard players operation #max ln = #players ln
scoreboard players set #k ln 2
scoreboard players operation #max ln *= #k ln
scoreboard players add #max ln 2
