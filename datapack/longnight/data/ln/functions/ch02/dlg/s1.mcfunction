# 由 tools/build_ch02.py 自動產生，請勿手動修改
execute if score #t ln matches 0 run tellraw @a {"text": "", "font": "lnai:ui", "extra": [{"text": "▶ 目標：", "color": "yellow", "bold": true}, {"text": "找到被切斷的接線箱, 修好它。", "color": "white"}]}
execute if score #t ln matches 0 run lnhud objective @a 找到被切斷的接線箱, 修好它。
execute if score #t ln matches 0 run execute as @a at @s run playsound lnai:sfx.objective master @s ~ ~ ~ 0.8 1
execute if score #t ln matches 60 run lnhud say @a 8CC08C 185 "狐狸" 我掃一下……看到了嗎? 發光那條就是電纜。斷口在崖邊下面。
execute if score #t ln matches 180 run lnhud say @a E0B050 110 "戰車" 切我們電話線? 這麼沒禮貌。
execute if score #t ln matches 260 run tellraw @a {"text": "", "font": "lnai:ui", "extra": [{"text": "（提示）", "color": "gray"}, {"text": "從觀測站東邊的平台走鐵階梯往下。在接線箱旁按右鍵開始修理, 待在旁邊 4 秒。", "color": "gray", "italic": true}]}
