#> asset:artifact/8805.super_book_of_all-seeing/trigger/see_world_asset/get_island_data
#
# 呪われた神器のデータを取得する
#
# @within function asset:artifact/8805.super_book_of_all-seeing/trigger/see_world_asset/

# データを取得
    data modify storage asset:temp 8805 set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].IslandData

# 状態によってテキストを設定
    execute if data storage asset:temp 8805{DispelPhase:0b} unless data storage asset:temp 8805{HasBoss:1b} run data modify storage asset:temp 8805.DispelPhaseText set value "浄化可能"
    execute if data storage asset:temp 8805{DispelPhase:0b} if data storage asset:temp 8805{HasBoss:1b} run data modify storage asset:temp 8805.DispelPhaseText set value "天使未召喚"
    execute if data storage asset:temp 8805{DispelPhase:1b} run data modify storage asset:temp 8805.DispelPhaseText set value "天使召喚済み"
    execute if data storage asset:temp 8805{DispelPhase:2b} run data modify storage asset:temp 8805.DispelPhaseText set value "浄化可能"
    execute if data storage asset:temp 8805{DispelPhase:3b} run data modify storage asset:temp 8805.DispelPhaseText set value "浄化済み"

# 天使のデータを取得
    data modify storage asset:temp 8805.GetAngelData.id set from storage asset:temp 8805.BossID
    function asset_manager:mob/summon/register.m with storage asset:temp 8805.GetAngelData
    # テキストを生成
        data modify storage asset:temp 8805.Angel set value '{"text":"", "extra":[{"storage":"asset:mob", "nbt":"Name", "interpret":true}, {"text":"\\u0003","font":"space"}, {"translate":"<ID:%1$s>","color":"gray","with":[{"storage":"asset:mob","nbt":"ID"}]} ]}'
    # 天使が存在しない場合のテキスト
        execute unless data storage asset:temp 8805{HasBoss:1b} run data modify storage asset:temp 8805.Angel set value "無し"

# 読み込まれるデータパックが存在しない場合のテキスト
    execute unless data storage asset:temp 8805.BossDatapack run data modify storage asset:temp 8805.BossDatapack set value "無し"
    # v1.0.6のTSBでは本来なら無いはずのBossDatapackがバグで付いている場合があるのでそれの対策(ゴリ押し)
        execute if data storage asset:temp 8805.BossDatapack unless data storage asset:temp 8805{HasBoss:1b} run data modify storage asset:temp 8805.BossDatapack set value "無し"
        execute if data storage asset:temp 8805{BossID:46} run data modify storage asset:temp 8805.BossDatapack set value "無し"
        execute if data storage asset:temp 8805{BossID:55} run data modify storage asset:temp 8805.BossDatapack set value "無し"
        execute if data storage asset:temp 8805{BossID:59} run data modify storage asset:temp 8805.BossDatapack set value "無し"
        execute if data storage asset:temp 8805{BossID:78} run data modify storage asset:temp 8805.BossDatapack set value "無し"
        execute if data storage asset:temp 8805{BossID:175} run data modify storage asset:temp 8805.BossDatapack set value "無し"
        execute if data storage asset:temp 8805{BossID:237} run data modify storage asset:temp 8805.BossDatapack set value "無し"
