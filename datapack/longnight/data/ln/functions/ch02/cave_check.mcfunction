# 由 tools/build_ch02.py 自動產生，請勿手動修改
scoreboard players set #out ln 0
execute as @a[gamemode=adventure] unless entity @s[x=31,y=62,z=1256,dx=13,dy=10,dz=13] run scoreboard players add #out ln 1
execute if score #out ln matches 0 run function ln:ch02/to_s7
