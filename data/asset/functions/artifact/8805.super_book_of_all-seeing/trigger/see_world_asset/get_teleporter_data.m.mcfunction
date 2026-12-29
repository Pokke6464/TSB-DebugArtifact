#> asset:artifact/8805.super_book_of_all-seeing/trigger/see_world_asset/get_teleporter_data.m
#
# テレポーターのデータを取得する
#
# @within function asset:artifact/8805.super_book_of_all-seeing/trigger/see_world_asset/

# GroupIDsを取得
    $data modify storage asset:temp 8805.GroupIDs set from storage asset:teleporter Teleporters[{ID:$(ID)}].Data.GroupIDs

# 起動状態を取得し、状態によってテキストを設定
    $data modify storage asset:temp 8805.ActivationState set from storage asset:teleporter Teleporters[{ID:$(ID)}].Data.ActivationState
    execute if data storage asset:temp 8805{ActivationState:"Activate"} unless data storage asset:temp 8805.Data{AngelProtection:1b} run data modify storage asset:temp 8805.ActivationStateText set value "起動中"
    execute if data storage asset:temp 8805{ActivationState:"Activate"} if data storage asset:temp 8805.Data{AngelProtection:1b} run data modify storage asset:temp 8805.ActivationStateText set value "使用不可"
    execute if data storage asset:temp 8805{ActivationState:"VisibleDeactivate"} run data modify storage asset:temp 8805.ActivationStateText set value "未起動"
    execute if data storage asset:temp 8805{ActivationState:"InvisibleDeactivate"} run data modify storage asset:temp 8805.ActivationStateText set value "未表示"
