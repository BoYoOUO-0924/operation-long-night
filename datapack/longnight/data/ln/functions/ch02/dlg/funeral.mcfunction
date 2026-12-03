# 由 tools/build_ch02.py 自動產生，請勿手動修改
execute if score #t ln matches 0 run tellraw @a {"text": "", "font": "lnai:ui", "extra": [{"text": "▶ 目標：", "color": "yellow", "bold": true}, {"text": "用探照燈照瞎巨砲的瞄準器。", "color": "white"}]}
execute if score #t ln matches 0 run lnhud objective @a 用探照燈照瞎巨砲的瞄準器。
execute if score #t ln matches 0 run execute as @a at @s run playsound lnai:sfx.objective master @s ~ ~ ~ 0.8 1
execute if score #t ln matches 40 run tellraw @a {"text": "", "font": "lnai:ui", "extra": [{"text": "（提示）", "color": "gray"}, {"text": "對著探照燈按右鍵坐上去, 光束跟著視線轉。巨砲充能時, 把光束對準砲管上方發藍光的瞄準鏡頭, 照滿 3 秒就會打偏；蹲下離開。", "color": "gray", "italic": true}]}
execute if score #t ln matches 100 run lnhud say @a 5BA8B0 240 "海神" (有線) 大船太慢, 躲不開。但只要它打偏一發, 就有一艘護衛艇能趁空檔溜出去。
