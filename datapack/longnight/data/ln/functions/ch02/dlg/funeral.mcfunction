# 由 tools/build_ch02.py 自動產生，請勿手動修改
execute if score #t ln matches 20 run lnhud say @a 5BA8B0 95 "海神" 命中……不, 等一下。
execute if score #t ln matches 80 run lnhud say @a 8CC08C 110 "狐狸" 是護盾! 飛彈根本打不進去!
execute if score #t ln matches 160 run lnhud say @a D05050 130 "守夜人" （無線電）你們看起來很驚訝。換我了。
execute if score #t ln matches 260 run lnhud say @a 8CC08C 170 "狐狸" 難怪他說不需要雷達……它是靠砲管上面那顆鏡頭在瞄準!
execute if score #t ln matches 360 run lnhud say @a 7FC8D8 100 "白鴉" 屋頂有探照燈。把它照瞎。
execute if score #t ln matches 400 run tellraw @a {"text": "", "font": "lnai:ui", "extra": [{"text": "▶ 目標：", "color": "yellow", "bold": true}, {"text": "上屋頂, 用探照燈照瞎巨砲的瞄準器。", "color": "white"}]}
execute if score #t ln matches 400 run lnhud objective @a 上屋頂, 用探照燈照瞎巨砲的瞄準器。
execute if score #t ln matches 400 run execute as @a at @s run playsound lnai:sfx.objective master @s ~ ~ ~ 0.8 1
execute if score #t ln matches 440 run tellraw @a {"text": "", "font": "lnai:ui", "extra": [{"text": "（提示）", "color": "gray"}, {"text": "對著探照燈按右鍵操作, 光束跟著視線轉；蹲下離開。", "color": "gray", "italic": true}]}
