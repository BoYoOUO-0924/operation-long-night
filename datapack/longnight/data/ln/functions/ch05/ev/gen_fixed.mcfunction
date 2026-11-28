# 由 tools/build_level.py 自動產生，請勿手動修改
scoreboard players set #evgen ln 2
execute unless score #cp ln matches 2.. run scoreboard players set #cp ln 1
function ln:ch05/cp_save
lnhud tint @a 00000000 40
kill @e[tag=ln_genhint]
effect clear @a slowness
effect clear @a mining_fatigue
function ln:ch05/ammo
function ln:ch05/evdlg/generator_fixed
