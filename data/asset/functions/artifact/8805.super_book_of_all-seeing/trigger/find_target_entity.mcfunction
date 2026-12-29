#> asset:artifact/8805.super_book_of_all-seeing/trigger/find_target_entity
#
# 視点先のentityにタグを付与
#
# @within function
#   asset:artifact/8805.super_book_of_all-seeing/trigger/find_target_entity
#   asset:artifact/8805.super_book_of_all-seeing/trigger/2.check_condition

# 
    execute positioned ~-0.8 ~-0.8 ~-0.8 as @e[type=#lib:living,tag=!this,dx=0,dy=0,dz=0,sort=random,limit=1] unless entity @s[type=!player,tag=!Enemy] positioned ~0.6 ~0.6 ~0.6 if entity @s[dx=0,dy=0,dz=0] run tag @s add 8805.Target

# 再帰
    execute unless entity @e[type=#lib:living,tag=8805.Target,distance=..2] positioned ^ ^ ^0.15 if entity @s[distance=..50] run function asset:artifact/8805.super_book_of_all-seeing/trigger/find_target_entity
