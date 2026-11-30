# 由 tools/build_ch02.py 自動產生，請勿手動修改
function ln:ch02/dlg/s6
function ln:ch02/lens_follow
execute if score #hold ln matches 1.. run scoreboard players remove #hold ln 1
execute if score #t ln matches 120.. unless score #hold ln matches 1.. run function ln:ch02/aim_move
execute if score #t ln matches 20.. run function ln:ch02/aim_beam
scoreboard players operation #tm ln = #t ln
scoreboard players set #k ln 80
scoreboard players operation #tm ln %= #k ln
execute if score #t ln matches 200.. if score #tm ln matches 0 unless score #hold ln matches 1.. run function ln:ch02/aim_fire
execute as @a[gamemode=adventure] at @s if block ~ ~ ~ water unless entity @s[x=31,y=62,z=1256,dx=13,dy=10,dz=13] run function ln:ch02/fell
execute positioned 43.5 95 1255.5 as @a[gamemode=adventure,distance=..3,scores={ln_cp=0}] run function ln:ch02/cp1
execute positioned 44.5 79 1292.5 as @a[gamemode=adventure,distance=..3,scores={ln_cp=1}] run function ln:ch02/cp2
execute if score #fox ln matches 0 positioned 42.5 88 1272.5 if entity @a[gamemode=adventure,distance=..9] run function ln:ch02/fox_down
execute if score #fox ln matches 1 run function ln:ch02/fox_wait
execute if score #t ln matches 140.. if entity @a[gamemode=adventure] if entity @a[gamemode=adventure] run function ln:ch02/cave_check
