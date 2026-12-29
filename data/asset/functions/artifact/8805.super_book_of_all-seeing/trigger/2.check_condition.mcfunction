#> asset:artifact/8805.super_book_of_all-seeing/trigger/2.check_condition
#
# 神器の発動条件をチェックします
#
# @within function asset:artifact/8805.super_book_of_all-seeing/trigger/1.trigger

# 神器の基本的な条件の確認を行うfunction、成功している場合CanUsedタグが付く auto/feet/legs/chest/head/mainhand/offhandを記載してね
    data modify storage asset:artifact DisabledCheckFlag.Believe set value true
    function asset:artifact/common/check_condition/auto
# 他にアイテム等確認する場合はここに書く

# 下を見ている(75-90)なら自身のステータスを確認するためチェック必要なし
# そうでないなら対象を視界に捉えているかチェック
    execute if entity @s[tag=CanUsed] unless entity @s[x_rotation=75..90.0] unless predicate lib:is_sneaking anchored eyes positioned ^ ^ ^ run function asset:artifact/8805.super_book_of_all-seeing/trigger/find_target_entity
    execute if entity @s[tag=CanUsed] unless entity @s[x_rotation=75..90.0] if predicate lib:is_sneaking anchored eyes positioned ^ ^ ^ run function asset:artifact/8805.super_book_of_all-seeing/trigger/find_target_entity_sneaking
    execute if entity @s[tag=CanUsed] unless entity @s[x_rotation=75..90.0] unless entity @e[tag=8805.Target,distance=..51] run tellraw @s {"text":"対象が見つかりません。","color":"red"}
    execute unless entity @s[x_rotation=75..90.0] unless entity @e[tag=8805.Target,distance=..51] run tag @s remove CanUsed

# CanUsedタグをチェックして3.main.mcfunctionを実行する
    execute if entity @s[tag=CanUsed] run function asset:artifact/8805.super_book_of_all-seeing/trigger/3.main
