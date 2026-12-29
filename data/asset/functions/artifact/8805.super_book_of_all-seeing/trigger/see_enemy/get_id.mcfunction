#> asset:artifact/8805.super_book_of_all-seeing/trigger/see_enemy/get_id
#
#
#
# @within function asset:artifact/8805.super_book_of_all-seeing/trigger/see_enemy/

# MobIDを取得
    execute store result storage asset:temp 8805.MobID int 1 run scoreboard players get @s MobID

# IDが存在しないならnullにする
    execute unless score @s MobID matches -2147483648..2147483647 run data modify storage asset:temp 8805.MobID set value "null"
