# 由 tools/build_ch02.py 自動產生，請勿手動修改
function ln:ch02/dlg/ending
execute if score #esc ln matches 1.. run function ln:ch02/dlg/ending_esc
execute if score #esc ln matches 0 run function ln:ch02/dlg/ending_noesc
function ln:ch02/dlg/ending_b
execute if score #t ln matches 400 run lnhud music @a ch05_after 80
execute if score #t ln matches 20..1640 as @a at @s run particle minecraft:dripping_water ~ ~3 ~ 3 1 3 0 1 normal @s
execute if score #t ln matches 1740 run function ln:ch02/finish
