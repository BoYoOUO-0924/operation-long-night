# 由 tools/build_ch02.py 自動產生，請勿手動修改
function ln:ch02/embers
function ln:ch02/lens_follow
execute if score #t ln matches 60 if score #sk1 ln matches 0 run function ln:ch02/barrage1
execute if score #t ln matches 110 if score #sk2 ln matches 0 run function ln:ch02/barrage2
execute if score #t ln matches 160 if score #sk3 ln matches 0 run function ln:ch02/barrage3
execute if score #t ln matches 300 run function ln:ch02/barrage4
execute if score #t ln matches 35 run function ln:ch02/blind35
execute if score #t ln matches 88 run function ln:ch02/blind88
execute if score #t ln matches 135 run function ln:ch02/blind135
execute if score #t ln matches 200 run function ln:ch02/blind200
execute if score #t ln matches 245 run function ln:ch02/blind245
execute if score #t ln matches 275 run function ln:ch02/blind275
