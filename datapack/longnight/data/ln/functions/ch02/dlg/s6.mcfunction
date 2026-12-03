# 由 tools/build_ch02.py 自動產生，請勿手動修改
execute if score #t ln matches 0 run lnhud say @a D05050 140 "守夜人" (無線電) 謝謝你們的燈, 獵犬。很亮。
execute if score #t ln matches 90 run lnhud say @a 7FC8D8 150 "白鴉" 它在轉向……它看到我們的燈了! 離開觀測站!
execute if score #t ln matches 100 run tellraw @a {"text": "", "font": "lnai:ui", "extra": [{"text": "▶ 目標：", "color": "yellow", "bold": true}, {"text": "沿著崖道往下逃, 別讓瞄準光追上你!", "color": "white"}]}
execute if score #t ln matches 100 run lnhud objective @a 沿著崖道往下逃, 別讓瞄準光追上你!
execute if score #t ln matches 100 run execute as @a at @s run playsound lnai:sfx.objective master @s ~ ~ ~ 0.8 1
execute if score #t ln matches 180 run lnhud say @a 8CC08C 130 "狐狸" 後門出去有鐵階梯, 下面有個海蝕洞!
