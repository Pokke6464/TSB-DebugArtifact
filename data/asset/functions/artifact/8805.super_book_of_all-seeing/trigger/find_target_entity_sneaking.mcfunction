#> asset:artifact/8805.super_book_of_all-seeing/trigger/find_target_entity_sneaking
#
# 視点先のentityにタグを付与(スニーク状態なので敵やプレイヤー以外も対象)
#
# @within function
#   asset:artifact/8805.super_book_of_all-seeing/trigger/find_target_entity_sneaking
#   asset:artifact/8805.super_book_of_all-seeing/trigger/2.check_condition

# dxyzはヒットボックスが無いエンティティを検知できないのでdistanceを使用
    execute as @e[tag=!this,distance=..1,sort=random,limit=1] unless entity @s[type=!#lib:living,tag=!Spawner,tag=!ContainerMarker,tag=!Trader,tag=!CursedArtifact,tag=!Teleporter] run tag @s add 8805.Target

# 再帰
    execute unless entity @e[tag=8805.Target,distance=..2] positioned ^ ^ ^0.5 if entity @s[distance=..50] run function asset:artifact/8805.super_book_of_all-seeing/trigger/find_target_entity_sneaking
