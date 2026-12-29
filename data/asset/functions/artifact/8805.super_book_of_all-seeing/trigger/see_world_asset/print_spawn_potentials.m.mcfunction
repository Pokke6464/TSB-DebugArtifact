#> asset:artifact/8805.super_book_of_all-seeing/trigger/see_world_asset/print_spawn_potentials.m
#
# モブのデータを取得し、テキストを表示する
#
# @within function asset:artifact/8805.super_book_of_all-seeing/trigger/see_world_asset/

# 要素からIdを取得し、それを基にモブのデータを取得
    $data modify storage asset:temp 8805.PrintSpawnPotentials.id set from storage asset:temp 8805.SpawnPotentials[-$(RecursionCount)].Id
    function asset_manager:mob/summon/register.m with storage asset:temp 8805.PrintSpawnPotentials

# テキストを表示
    $tellraw @p[tag=this] {"text":"", "extra":[{"storage":"asset:mob", "nbt":"Name", "interpret":true, "hoverEvent":{"action":"show_text", "value":[{"text":"体力: "}, {"storage":"asset:mob", "nbt":"Health"}, {"text":"\nSpawnPotentials: "}, {"storage":"asset:temp", "nbt":"8805.SpawnPotentials[-$(RecursionCount)]"}] }}]}

# RecursionCountを1減らし、0ではないなら再帰してreturn
    execute store result storage asset:temp 8805.PrintSpawnPotentials.RecursionCount byte 0.9999999999 run data get storage asset:temp 8805.PrintSpawnPotentials.RecursionCount
    execute unless data storage asset:temp 8805.PrintSpawnPotentials{RecursionCount:0b} run return run function asset:artifact/8805.super_book_of_all-seeing/trigger/see_world_asset/print_spawn_potentials.m with storage asset:temp 8805.PrintSpawnPotentials
