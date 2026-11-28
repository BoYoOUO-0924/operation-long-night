# 由 tools/build_ch02.py 自動產生，請勿手動修改
execute if score #t ln matches 0 run tellraw @a {"text": "", "font": "lnai:ui", "extra": [{"text": "▶ 目標：", "color": "yellow", "bold": true}, {"text": "回到觀測站。", "color": "white"}]}
execute if score #t ln matches 0 run lnhud objective @a 回到觀測站。
execute if score #t ln matches 0 run execute as @a at @s run playsound lnai:sfx.objective master @s ~ ~ ~ 0.8 1
execute if score #t ln matches 40 run lnhud say @a 8CC08C 100 "狐狸" 回來, 我這裡有望遠鏡。
