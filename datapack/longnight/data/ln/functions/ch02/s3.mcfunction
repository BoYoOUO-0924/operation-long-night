# 由 tools/build_ch02.py 自動產生，請勿手動修改
execute if score #t ln matches 10 run execute as @a at @s run playsound minecraft:entity.warden.emerge master @s ~ ~ ~ 2 0.5
execute if score #t ln matches 10 run execute as @a at @s run playsound lnai:sfx.boom master @s ~ ~ ~ 1.2 0.4
execute if score #t ln matches 55 run execute as @a at @s run playsound minecraft:entity.warden.emerge master @s ~ ~ ~ 2 0.4
execute if score #t ln matches 15..110 run particle minecraft:block snow_block 2.6 134.5 1427.4 4 1.5 4 0 30 force @a
execute if score #t ln matches 15..110 run particle minecraft:cloud 2.6 134.5 1427.4 4 1.2 4 0.06 8 force @a
execute if score #t ln matches 15..110 run particle minecraft:falling_dust snow_block 2.6 139 1427.4 5 3 5 0 10 force @a
execute if score #t ln matches 15..110 run particle minecraft:block snow_block 5.4 123.5 1418.4 4 1.5 4 0 30 force @a
execute if score #t ln matches 15..110 run particle minecraft:cloud 5.4 123.5 1418.4 4 1.2 4 0.06 8 force @a
execute if score #t ln matches 15..110 run particle minecraft:falling_dust snow_block 5.4 128 1418.4 5 3 5 0 10 force @a
execute if score #t ln matches 15..110 run particle minecraft:block snow_block -5.3 127.5 1415.6 4 1.5 4 0 30 force @a
execute if score #t ln matches 15..110 run particle minecraft:cloud -5.3 127.5 1415.6 4 1.2 4 0.06 8 force @a
execute if score #t ln matches 15..110 run particle minecraft:falling_dust snow_block -5.3 132 1415.6 5 3 5 0 10 force @a
execute if score #t ln matches 15..110 run particle minecraft:block snow_block -13.8 140.5 1406.6 4 1.5 4 0 30 force @a
execute if score #t ln matches 15..110 run particle minecraft:cloud -13.8 140.5 1406.6 4 1.2 4 0.06 8 force @a
execute if score #t ln matches 15..110 run particle minecraft:falling_dust snow_block -13.8 145 1406.6 5 3 5 0 10 force @a
execute if score #t ln matches 15..110 run particle minecraft:block snow_block 1.7 144.5 1437.3 4 1.5 4 0 30 force @a
execute if score #t ln matches 15..110 run particle minecraft:cloud 1.7 144.5 1437.3 4 1.2 4 0.06 8 force @a
execute if score #t ln matches 15..110 run particle minecraft:falling_dust snow_block 1.7 149 1437.3 5 3 5 0 10 force @a
execute if score #t ln matches 15..110 run particle minecraft:block snow_block 12.4 132.5 1434.6 4 1.5 4 0 30 force @a
execute if score #t ln matches 15..110 run particle minecraft:cloud 12.4 132.5 1434.6 4 1.2 4 0.06 8 force @a
execute if score #t ln matches 15..110 run particle minecraft:falling_dust snow_block 12.4 137 1434.6 5 3 5 0 10 force @a
execute if score #t ln matches 15..110 run particle minecraft:block snow_block 5.7 120.5 1407.9 4 1.5 4 0 30 force @a
execute if score #t ln matches 15..110 run particle minecraft:cloud 5.7 120.5 1407.9 4 1.2 4 0.06 8 force @a
execute if score #t ln matches 15..110 run particle minecraft:falling_dust snow_block 5.7 125 1407.9 5 3 5 0 10 force @a
execute if score #t ln matches 30 run summon block_display -21 148 1427 {Tags:["ln","c2_crk0"],Rotation:[0.0f,0.0f],view_range:16f,brightness:{sky:15,block:15},block_state:{Name:"minecraft:light_blue_stained_glass"},Glowing:1b,glow_color_override:6737151,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.4f,0f,-0.4f],scale:[0.8f,26f,0.8f]}}
execute if score #t ln matches 30 run particle minecraft:electric_spark -21.0 151 1427.0 0.6 2 0.6 0.5 60 force @a
execute if score #t ln matches 30 run particle minecraft:end_rod -21.0 152 1427.0 0.3 3 0.3 0.08 30 force @a
execute if score #t ln matches 30 run particle minecraft:cloud -21.0 151 1427.0 1 0.5 1 0.08 20 force @a
execute if score #t ln matches 30 run execute as @a at @s run playsound minecraft:block.respawn_anchor.charge master @s ~ ~ ~ 1.2 0.5
execute if score #t ln matches 44 run kill @e[tag=c2_crk0]
execute if score #t ln matches 45 run summon block_display -1.5 147 1440.9 {Tags:["ln","c2_crk1"],Rotation:[0.0f,0.0f],view_range:16f,brightness:{sky:15,block:15},block_state:{Name:"minecraft:light_blue_stained_glass"},Glowing:1b,glow_color_override:6737151,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.4f,0f,-0.4f],scale:[0.8f,26f,0.8f]}}
execute if score #t ln matches 45 run particle minecraft:electric_spark -1.5 150 1440.9 0.6 2 0.6 0.5 60 force @a
execute if score #t ln matches 45 run particle minecraft:end_rod -1.5 151 1440.9 0.3 3 0.3 0.08 30 force @a
execute if score #t ln matches 45 run particle minecraft:cloud -1.5 150 1440.9 1 0.5 1 0.08 20 force @a
execute if score #t ln matches 45 run execute as @a at @s run playsound minecraft:block.respawn_anchor.charge master @s ~ ~ ~ 1.2 0.58
execute if score #t ln matches 59 run kill @e[tag=c2_crk1]
execute if score #t ln matches 60 run summon block_display -6.5 131 1423.8 {Tags:["ln","c2_crk2"],Rotation:[0.0f,0.0f],view_range:16f,brightness:{sky:15,block:15},block_state:{Name:"minecraft:light_blue_stained_glass"},Glowing:1b,glow_color_override:6737151,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.4f,0f,-0.4f],scale:[0.8f,26f,0.8f]}}
execute if score #t ln matches 60 run particle minecraft:electric_spark -6.5 134 1423.8 0.6 2 0.6 0.5 60 force @a
execute if score #t ln matches 60 run particle minecraft:end_rod -6.5 135 1423.8 0.3 3 0.3 0.08 30 force @a
execute if score #t ln matches 60 run particle minecraft:cloud -6.5 134 1423.8 1 0.5 1 0.08 20 force @a
execute if score #t ln matches 60 run execute as @a at @s run playsound minecraft:block.respawn_anchor.charge master @s ~ ~ ~ 1.2 0.66
execute if score #t ln matches 74 run kill @e[tag=c2_crk2]
execute if score #t ln matches 75 run summon block_display -17.5 167 1442.9 {Tags:["ln","c2_crk3"],Rotation:[0.0f,0.0f],view_range:16f,brightness:{sky:15,block:15},block_state:{Name:"minecraft:light_blue_stained_glass"},Glowing:1b,glow_color_override:6737151,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.4f,0f,-0.4f],scale:[0.8f,26f,0.8f]}}
execute if score #t ln matches 75 run particle minecraft:electric_spark -17.5 170 1442.9 0.6 2 0.6 0.5 60 force @a
execute if score #t ln matches 75 run particle minecraft:end_rod -17.5 171 1442.9 0.3 3 0.3 0.08 30 force @a
execute if score #t ln matches 75 run particle minecraft:cloud -17.5 170 1442.9 1 0.5 1 0.08 20 force @a
execute if score #t ln matches 75 run execute as @a at @s run playsound minecraft:block.respawn_anchor.charge master @s ~ ~ ~ 1.2 0.74
execute if score #t ln matches 89 run kill @e[tag=c2_crk3]
execute if score #t ln matches 90 run summon block_display -20.4 155 1434.1 {Tags:["ln","c2_crk4"],Rotation:[0.0f,0.0f],view_range:16f,brightness:{sky:15,block:15},block_state:{Name:"minecraft:light_blue_stained_glass"},Glowing:1b,glow_color_override:6737151,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.4f,0f,-0.4f],scale:[0.8f,26f,0.8f]}}
execute if score #t ln matches 90 run particle minecraft:electric_spark -20.4 158 1434.1 0.6 2 0.6 0.5 60 force @a
execute if score #t ln matches 90 run particle minecraft:end_rod -20.4 159 1434.1 0.3 3 0.3 0.08 30 force @a
execute if score #t ln matches 90 run particle minecraft:cloud -20.4 158 1434.1 1 0.5 1 0.08 20 force @a
execute if score #t ln matches 90 run execute as @a at @s run playsound minecraft:block.respawn_anchor.charge master @s ~ ~ ~ 1.2 0.8200000000000001
execute if score #t ln matches 104 run kill @e[tag=c2_crk4]
execute if score #t ln matches 15..100 run particle minecraft:block deepslate -11.5 152 1432.5 9 2 9 0 30 force @a
execute if score #t ln matches 100 run function ln:ch02/gun_rise_fast
execute if score #t ln matches 100 run execute as @a at @s run playsound lnai:sfx.boom master @s ~ ~ ~ 2 0.5
execute if score #t ln matches 100 run execute as @a at @s run playsound minecraft:entity.ravager.roar master @s ~ ~ ~ 2 0.5
execute if score #t ln matches 100 run particle minecraft:explosion_emitter -11.5 152 1432.5 4 1 4 0 3 force @a
execute if score #t ln matches 104 run execute as @a at @s run playsound minecraft:block.piston.extend master @s ~ ~ ~ 2 0.5
execute if score #t ln matches 100..150 run particle minecraft:block deepslate -11.5 152 1432.5 10 3 10 0 80 force @a
execute if score #t ln matches 100..150 run particle minecraft:block snow_block -11.5 152 1432.5 10 4 10 0 60 force @a
execute if score #t ln matches 100..150 run particle minecraft:large_smoke -11.5 152 1432.5 9 3 9 0.06 25 force @a
execute if score #t ln matches 100..150 run particle minecraft:cloud -11.5 152 1432.5 10 3 10 0.12 12 force @a
execute if score #t ln matches 150 run function ln:ch02/gun_rise_lock
execute if score #t ln matches 150 run execute as @a at @s run playsound minecraft:block.piston.extend master @s ~ ~ ~ 2 0.35
execute if score #t ln matches 166 run function ln:ch02/gun_extend
execute if score #t ln matches 166 run execute as @a at @s run playsound minecraft:block.piston.extend master @s ~ ~ ~ 2 0.5
execute if score #t ln matches 166 run execute as @a at @s run playsound minecraft:entity.iron_golem.repair master @s ~ ~ ~ 2 0.5
execute if score #t ln matches 166..190 run particle minecraft:electric_spark 42.1 162.0 1416.3 6 2 6 0.3 4 force @a
execute if score #t ln matches 150..190 run particle minecraft:block deepslate -11.5 152 1432.5 9 1 9 0 25 force @a
execute if score #t ln matches 190 run execute as @a at @s run playsound minecraft:block.anvil.land master @s ~ ~ ~ 2 0.5
execute if score #t ln matches 190 run execute as @a at @s run playsound minecraft:block.iron_door.close master @s ~ ~ ~ 2 0.5
execute if score #t ln matches 190 run execute as @a at @s run playsound lnai:sfx.boom master @s ~ ~ ~ 1.6 0.6
execute if score #t ln matches 190 run particle minecraft:explosion -11.5 152 1432.5 8 0.5 8 0 12 force @a
execute if score #t ln matches 190..240 run particle minecraft:cloud -11.5 155 1432.5 9 1.5 9 0.15 18 force @a
execute if score #t ln matches 190..240 run particle minecraft:campfire_cosy_smoke -11.5 157 1432.5 8 1 8 0.03 3 force @a
execute if score #t ln matches 192 run execute as @a at @s run playsound minecraft:block.fire.extinguish master @s ~ ~ ~ 2 0.5
execute if score #t ln matches 192 run function ln:ch02/gun_red
execute if score #t ln matches 202 run function ln:ch02/gun_red_off
execute if score #t ln matches 212 run function ln:ch02/gun_red
execute if score #t ln matches 222 run function ln:ch02/gun_red_off
execute if score #t ln matches 232 run function ln:ch02/gun_red
execute if score #t ln matches 242 run function ln:ch02/gun_red_off
execute if score #t ln matches 252 run function ln:ch02/gun_red
execute if score #t ln matches 262 run function ln:ch02/gun_red_off
execute if score #t ln matches 272 run function ln:ch02/gun_red
execute if score #t ln matches 282 run function ln:ch02/gun_red_off
execute if score #t ln matches 292 run function ln:ch02/gun_red
execute if score #t ln matches 302 run function ln:ch02/gun_red_off
execute if score #t ln matches 312 run function ln:ch02/gun_red
execute if score #t ln matches 322 run function ln:ch02/gun_red_off
execute if score #t ln matches 332 run function ln:ch02/gun_red
execute if score #t ln matches 342 run function ln:ch02/gun_red_off
execute if score #t ln matches 352 run function ln:ch02/gun_red
execute if score #t ln matches 362 run function ln:ch02/gun_red_off
execute if score #t ln matches 372 run function ln:ch02/gun_red
execute if score #t ln matches 382 run function ln:ch02/gun_red_off
execute if score #t ln matches 392 run function ln:ch02/gun_red
execute if score #t ln matches 402 run function ln:ch02/gun_red_off
execute if score #t ln matches 412 run function ln:ch02/gun_red
execute if score #t ln matches 422 run function ln:ch02/gun_red_off
execute if score #t ln matches 432 run function ln:ch02/gun_red
execute if score #t ln matches 442 run function ln:ch02/gun_red_off
execute if score #t ln matches 452 run function ln:ch02/gun_red
execute if score #t ln matches 462 run function ln:ch02/gun_red_off
execute if score #t ln matches 472 run function ln:ch02/gun_red
execute if score #t ln matches 482 run function ln:ch02/gun_red_off
execute if score #t ln matches 492 run function ln:ch02/gun_red
execute if score #t ln matches 502 run function ln:ch02/gun_red_off
execute if score #t ln matches 512 run function ln:ch02/gun_red
execute if score #t ln matches 522 run function ln:ch02/gun_red_off
execute if score #t ln matches 532 run function ln:ch02/gun_red
execute if score #t ln matches 542 run function ln:ch02/gun_red_off
execute if score #t ln matches 552 run function ln:ch02/gun_red
execute if score #t ln matches 562 run function ln:ch02/gun_red_off
execute if score #t ln matches 572 run function ln:ch02/gun_red
execute if score #t ln matches 582 run function ln:ch02/gun_red_off
execute if score #t ln matches 592 run function ln:ch02/gun_red
execute if score #t ln matches 602 run function ln:ch02/gun_red_off
execute if score #t ln matches 612 run function ln:ch02/gun_red
execute if score #t ln matches 622 run function ln:ch02/gun_red_off
execute if score #t ln matches 632 run function ln:ch02/gun_red
execute if score #t ln matches 642 run function ln:ch02/gun_red_off
execute if score #t ln matches 652 run function ln:ch02/gun_red
execute if score #t ln matches 662 run function ln:ch02/gun_red_off
execute if score #t ln matches 672 run function ln:ch02/gun_red
execute if score #t ln matches 682 run function ln:ch02/gun_red_off
execute if score #t ln matches 692 run function ln:ch02/gun_red
execute if score #t ln matches 702 run function ln:ch02/gun_red_off
execute if score #t ln matches 712 run function ln:ch02/gun_red
execute if score #t ln matches 722 run function ln:ch02/gun_red_off
execute if score #t ln matches 732 run function ln:ch02/gun_red
execute if score #t ln matches 742 run function ln:ch02/gun_red_off
execute if score #t ln matches 752 run function ln:ch02/gun_red
execute if score #t ln matches 762 run function ln:ch02/gun_red_off
execute if score #t ln matches 772 run function ln:ch02/gun_red
execute if score #t ln matches 782 run function ln:ch02/gun_red_off
execute if score #t ln matches 792 run function ln:ch02/gun_red
execute if score #t ln matches 802 run function ln:ch02/gun_red_off
execute if score #t ln matches 812 run function ln:ch02/gun_red
execute if score #t ln matches 822 run function ln:ch02/gun_red_off
execute if score #t ln matches 832 run function ln:ch02/gun_red
execute if score #t ln matches 842 run function ln:ch02/gun_red_off
execute if score #t ln matches 852 run function ln:ch02/gun_red
execute if score #t ln matches 862 run function ln:ch02/gun_red_off
execute if score #t ln matches 872 run function ln:ch02/gun_red
execute if score #t ln matches 882 run function ln:ch02/gun_red_off
execute if score #t ln matches 892 run function ln:ch02/gun_red
execute if score #t ln matches 902 run function ln:ch02/gun_red_off
execute if score #t ln matches 912 run function ln:ch02/gun_red
execute if score #t ln matches 922 run function ln:ch02/gun_red_off
execute if score #t ln matches 932 run function ln:ch02/gun_red
execute if score #t ln matches 942 run function ln:ch02/gun_red_off
execute if score #t ln matches 952 run function ln:ch02/gun_red
execute if score #t ln matches 962 run function ln:ch02/gun_red_off
execute if score #t ln matches 196 run function ln:ch02/gun_strip1
execute if score #t ln matches 196 run execute as @a at @s run playsound minecraft:block.beacon.power_select master @s ~ ~ ~ 1.2 0.62
execute if score #t ln matches 201 run function ln:ch02/gun_strip2
execute if score #t ln matches 201 run execute as @a at @s run playsound minecraft:block.beacon.power_select master @s ~ ~ ~ 1.2 0.74
execute if score #t ln matches 206 run function ln:ch02/gun_strip3
execute if score #t ln matches 206 run execute as @a at @s run playsound minecraft:block.beacon.power_select master @s ~ ~ ~ 1.2 0.86
execute if score #t ln matches 211 run function ln:ch02/gun_strip4
execute if score #t ln matches 211 run execute as @a at @s run playsound minecraft:block.beacon.power_select master @s ~ ~ ~ 1.2 0.98
execute if score #t ln matches 216 run function ln:ch02/gun_strip5
execute if score #t ln matches 216 run execute as @a at @s run playsound minecraft:block.beacon.power_select master @s ~ ~ ~ 1.2 1.1
execute if score #t ln matches 221 run function ln:ch02/gun_strip6
execute if score #t ln matches 221 run execute as @a at @s run playsound minecraft:block.beacon.power_select master @s ~ ~ ~ 1.2 1.22
execute if score #t ln matches 226 run function ln:ch02/gun_strip7
execute if score #t ln matches 226 run execute as @a at @s run playsound minecraft:block.beacon.power_select master @s ~ ~ ~ 1.2 1.3399999999999999
execute if score #t ln matches 240 run function ln:ch02/gun_lens_on
execute if score #t ln matches 240 run execute as @a at @s run playsound minecraft:block.beacon.activate master @s ~ ~ ~ 2 0.5
execute if score #t ln matches 240..270 run execute as @e[tag=c2_lens] at @s run particle minecraft:electric_spark ~ ~ ~ 3 3 3 0.4 12 force @a
execute if score #t ln matches 400 run execute as @e[tag=c2_glow] run data merge entity @s {block_state:{Name:"minecraft:sea_lantern"}}
execute if score #t ln matches 400 run execute as @a at @s run playsound minecraft:entity.warden.sonic_charge master @s ~ ~ ~ 2 0.6
execute if score #t ln matches 400..444 run particle minecraft:electric_spark 42.1 162.0 1416.3 2 2 2 0.4 12 force @a
execute if score #t ln matches 444 run particle minecraft:flash 42.1 162.0 1416.3 0 0 0 0 1 force @a
execute if score #t ln matches 444 run particle minecraft:explosion 42.1 162.0 1416.3 1 1 1 0 4 force @a
execute if score #t ln matches 444 run execute as @a at @s run playsound minecraft:entity.warden.sonic_boom master @s ~ ~ ~ 2 0.6
execute if score #t ln matches 444 run lnhud tint @a 60C0E0FF 10 flash
execute if score #t ln matches 444 run particle minecraft:end_rod 42.1 162.0 1416.3 0.1 0.1 0.1 0 2 force @a
execute if score #t ln matches 444 run particle minecraft:end_rod 45.7 158.5 1415.2 0.1 0.1 0.1 0 2 force @a
execute if score #t ln matches 444 run particle minecraft:end_rod 49.2 155.0 1414.2 0.1 0.1 0.1 0 2 force @a
execute if score #t ln matches 444 run particle minecraft:end_rod 52.8 151.5 1413.1 0.1 0.1 0.1 0 2 force @a
execute if score #t ln matches 444 run particle minecraft:end_rod 56.3 148.0 1412.0 0.1 0.1 0.1 0 2 force @a
execute if score #t ln matches 444 run particle minecraft:end_rod 59.9 144.5 1411.0 0.1 0.1 0.1 0 2 force @a
execute if score #t ln matches 444 run particle minecraft:end_rod 63.4 141.0 1409.9 0.1 0.1 0.1 0 2 force @a
execute if score #t ln matches 444 run particle minecraft:end_rod 67.0 137.5 1408.8 0.1 0.1 0.1 0 2 force @a
execute if score #t ln matches 444 run particle minecraft:end_rod 70.5 134.0 1407.8 0.1 0.1 0.1 0 2 force @a
execute if score #t ln matches 444 run particle minecraft:end_rod 74.1 130.5 1406.7 0.1 0.1 0.1 0 2 force @a
execute if score #t ln matches 444 run particle minecraft:end_rod 77.6 127.0 1405.6 0.1 0.1 0.1 0 2 force @a
execute if score #t ln matches 444 run particle minecraft:end_rod 81.2 123.5 1404.6 0.1 0.1 0.1 0 2 force @a
execute if score #t ln matches 444 run particle minecraft:end_rod 84.7 120.0 1403.5 0.1 0.1 0.1 0 2 force @a
execute if score #t ln matches 444 run particle minecraft:end_rod 88.3 116.5 1402.5 0.1 0.1 0.1 0 2 force @a
execute if score #t ln matches 444 run particle minecraft:end_rod 91.8 113.0 1401.4 0.1 0.1 0.1 0 2 force @a
execute if score #t ln matches 444 run particle minecraft:end_rod 95.4 109.5 1400.3 0.1 0.1 0.1 0 2 force @a
execute if score #t ln matches 444 run particle minecraft:end_rod 98.9 106.0 1399.3 0.1 0.1 0.1 0 2 force @a
execute if score #t ln matches 444 run particle minecraft:end_rod 102.5 102.5 1398.2 0.1 0.1 0.1 0 2 force @a
execute if score #t ln matches 444 run particle minecraft:end_rod 106.0 99.0 1397.1 0.1 0.1 0.1 0 2 force @a
execute if score #t ln matches 444 run particle minecraft:end_rod 109.6 95.5 1396.1 0.1 0.1 0.1 0 2 force @a
execute if score #t ln matches 444 run particle minecraft:end_rod 113.1 92.0 1395.0 0.1 0.1 0.1 0 2 force @a
execute if score #t ln matches 444 run particle minecraft:end_rod 116.7 88.5 1393.9 0.1 0.1 0.1 0 2 force @a
execute if score #t ln matches 444 run particle minecraft:end_rod 120.2 85.0 1392.9 0.1 0.1 0.1 0 2 force @a
execute if score #t ln matches 444 run particle minecraft:end_rod 123.8 81.5 1391.8 0.1 0.1 0.1 0 2 force @a
execute if score #t ln matches 444 run particle minecraft:end_rod 127.3 78.0 1390.8 0.1 0.1 0.1 0 2 force @a
execute if score #t ln matches 444 run particle minecraft:end_rod 130.9 74.5 1389.7 0.1 0.1 0.1 0 2 force @a
execute if score #t ln matches 444 run particle minecraft:end_rod 134.4 71.0 1388.6 0.1 0.1 0.1 0 2 force @a
execute if score #t ln matches 444 run particle minecraft:end_rod 138.0 67.5 1387.6 0.1 0.1 0.1 0 2 force @a
execute if score #t ln matches 444 run particle minecraft:end_rod 141.5 64.0 1386.5 0.1 0.1 0.1 0 2 force @a
execute if score #t ln matches 444 run summon block_display 42.1 162 1416.29 {Tags:["ln","c2_shot"],Rotation:[-106.7f,43.4f],view_range:16f,brightness:{sky:15,block:15},block_state:{Name:"minecraft:light_blue_stained_glass"},Glowing:1b,glow_color_override:6737151,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.9f,-0.9f,0f],scale:[1.8f,1.8f,142.7f]}}
execute if score #t ln matches 444 run summon block_display 42.1 162 1416.29 {Tags:["ln","c2_shot"],Rotation:[-106.7f,43.4f],view_range:16f,brightness:{sky:15,block:15},block_state:{Name:"minecraft:sea_lantern"},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.35f,-0.35f,0f],scale:[0.7f,0.7f,142.7f]}}
execute if score #t ln matches 444 run particle minecraft:explosion_emitter 141.5 64 1386.5 1 1 1 0 2 force @a
execute if score #t ln matches 444 run particle minecraft:large_smoke 141.5 64 1386.5 1.5 1.5 1.5 0.05 40 force @a
execute if score #t ln matches 444 run particle minecraft:lava 141.5 64 1386.5 1 1 1 0 20 force @a
execute if score #t ln matches 444 run playsound lnai:sfx.boom master @a 141.5 64 1386.5 14 0.9
execute if score #t ln matches 444 run playsound minecraft:entity.generic.explode master @a 141.5 64 1386.5 9.8 0.7
execute if score #t ln matches 444 run particle minecraft:flash 141.5 64 1386.5 0 0 0 0 1 force @a
execute if score #t ln matches 444 run scoreboard players set #sk5 ln 1
execute if score #t ln matches 456 run kill @e[tag=c2_shot]
execute if score #t ln matches 444..664 run particle minecraft:flame 141.5 66 1386.5 2 2 7 0.03 25 force @a
execute if score #t ln matches 444..664 run particle minecraft:lava 141.5 66 1386.5 2 1 6 0 2 force @a
execute if score #t ln matches 444..664 run particle minecraft:campfire_signal_smoke 141.5 68 1386.5 1.5 1 5 0.02 3 force @a
execute if score #t ln matches 470 run particle minecraft:explosion_emitter 141.5 66 1392.5 1 1 1 0 2 force @a
execute if score #t ln matches 470 run particle minecraft:large_smoke 141.5 66 1392.5 1.5 1.5 1.5 0.05 40 force @a
execute if score #t ln matches 470 run particle minecraft:lava 141.5 66 1392.5 1 1 1 0 20 force @a
execute if score #t ln matches 470 run playsound lnai:sfx.boom master @a 141.5 66 1392.5 10 0.9
execute if score #t ln matches 470 run playsound minecraft:entity.generic.explode master @a 141.5 66 1392.5 7.0 0.7
execute if score #t ln matches 496 run particle minecraft:explosion_emitter 141.5 66 1386.5 1 1 1 0 2 force @a
execute if score #t ln matches 496 run particle minecraft:large_smoke 141.5 66 1386.5 1.5 1.5 1.5 0.05 40 force @a
execute if score #t ln matches 496 run particle minecraft:lava 141.5 66 1386.5 1 1 1 0 20 force @a
execute if score #t ln matches 496 run playsound lnai:sfx.boom master @a 141.5 66 1386.5 10 0.9
execute if score #t ln matches 496 run playsound minecraft:entity.generic.explode master @a 141.5 66 1386.5 7.0 0.7
execute if score #t ln matches 519 run particle minecraft:explosion_emitter 141.5 66 1380.5 1 1 1 0 2 force @a
execute if score #t ln matches 519 run particle minecraft:large_smoke 141.5 66 1380.5 1.5 1.5 1.5 0.05 40 force @a
execute if score #t ln matches 519 run particle minecraft:lava 141.5 66 1380.5 1 1 1 0 20 force @a
execute if score #t ln matches 519 run playsound lnai:sfx.boom master @a 141.5 66 1380.5 10 0.9
execute if score #t ln matches 519 run playsound minecraft:entity.generic.explode master @a 141.5 66 1380.5 7.0 0.7
execute if score #t ln matches 450 run execute as @e[tag=c2_glow] run data merge entity @s {block_state:{Name:"minecraft:light_blue_stained_glass"}}
execute if score #t ln matches 512..612 run function ln:ch02/shield
execute if score #t ln matches 612 run kill @e[tag=c2_shield]
function ln:ch02/lens_follow
