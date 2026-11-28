# 由 tools/build_ch02.py 自動產生，請勿手動修改
tellraw @a {"text": "", "font": "lnai:ui", "extra": [{"text": "▶ 目標：", "color": "yellow", "bold": true}, {"text": "用望遠鏡找出三個能量源, 對準它們標記。", "color": "white"}]}
lnhud objective @a 用望遠鏡找出三個能量源, 對準它們標記。
execute as @a at @s run playsound lnai:sfx.objective master @s ~ ~ ~ 0.8 1
