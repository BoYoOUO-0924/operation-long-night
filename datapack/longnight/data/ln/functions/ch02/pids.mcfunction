# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard objectives add ln_pid dummy
scoreboard players reset @a ln_pid
tag @a[gamemode=adventure] add c2_nopid
execute as @a[tag=c2_nopid,limit=1,sort=random] run function ln:ch02/pid_1
execute as @a[tag=c2_nopid,limit=1,sort=random] run function ln:ch02/pid_2
execute as @a[tag=c2_nopid,limit=1,sort=random] run function ln:ch02/pid_3
execute as @a[tag=c2_nopid,limit=1,sort=random] run function ln:ch02/pid_4
tag @a remove c2_nopid
