# 由 tools/build_level.py 自動產生，請勿手動修改
execute as @e[tag=ln_fox] positioned 93 136 961 unless entity @s[distance=..3] run tp @s 93 136 961
execute as @e[tag=ln_tank] positioned 90 136 962 unless entity @s[distance=..3] run tp @s 90 136 962
execute as @e[tag=ln_officer] positioned 88 136 961 unless entity @s[distance=..3] run tp @s 88 136 961
execute as @e[tag=ln_baiya] positioned 88 142 959 unless entity @s[distance=..3] run tp @s 88 142 959
data merge entity @e[tag=ln_officer,limit=1] {NoAI:1b}
