# 由 tools/build_ch02.py 自動產生，請勿手動修改
execute if score #t ln matches 0 run tellraw @a {"text": "", "font": "lnai:ui", "extra": [{"text": "▶ 目標：", "color": "yellow", "bold": true}, {"text": "用探照燈照瞎巨砲的瞄準器。", "color": "white"}]}
execute if score #t ln matches 0 run lnhud objective @a 用探照燈照瞎巨砲的瞄準器。
execute if score #t ln matches 0 run execute as @a at @s run playsound lnai:sfx.objective master @s ~ ~ ~ 0.8 1
execute if score #t ln matches 40 run tellraw @a {"text": "", "font": "lnai:ui", "extra": [{"text": "（提示）", "color": "gray"}, {"text": "對著探照燈按右鍵操作, 光束跟著視線轉；操作時可以用望遠鏡放大, 蹲下離開。", "color": "gray", "italic": true}]}
