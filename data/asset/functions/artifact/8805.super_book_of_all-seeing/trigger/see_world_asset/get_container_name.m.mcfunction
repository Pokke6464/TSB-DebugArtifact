#> asset:artifact/8805.super_book_of_all-seeing/trigger/see_world_asset/get_container_name.m
#
# 報酬コンテナの名前を取得する
#
# @within function asset:artifact/8805.super_book_of_all-seeing/trigger/see_world_asset/

# ブロックのIDから識別子にする
    $data modify storage asset:temp 8805.Name set value '{"translate":"block.minecraft.$(Block)"}'

# CustomNameがあればそっちで上書き
    execute if data storage asset:temp 8805.CustomName run data modify storage asset:temp 8805.Name set from storage asset:temp 8805.CustomName
