# 由 tools/build_ch01.py 自動產生，請勿手動修改
scoreboard players operation #max ln = #players ln
scoreboard players set #k ln 3
scoreboard players operation #max ln *= #k ln
scoreboard players add #max ln 5
scoreboard players operation #k ln *= #count ln
scoreboard players operation #max ln += #k ln
scoreboard players set #dti ln 500
scoreboard players set #k ln 120
scoreboard players operation #k ln *= #count ln
scoreboard players operation #dti ln -= #k ln
