#> asset:artifact/8805.super_book_of_all-seeing/trigger/see_world_asset/
#
# 実行者の情報を表示
#
# @within function asset:artifact/8805.super_book_of_all-seeing/trigger/3.main

# VFX
    execute at @s run particle minecraft:enchant ~ ~0.25 ~ 0.4 0.5 0.4 0 100
    execute at @s run particle minecraft:instant_effect ~ ~0.5 ~ 0.4 0.4 0.4 0 5

# 必要なデータを取得
    function oh_my_dat:please
    execute if entity @s[tag=Spawner] run data modify storage asset:temp 8805 set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].SpawnerData
    execute if entity @s[tag=ContainerMarker] run data modify storage asset:temp 8805 set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].ContainerData
    execute if entity @s[tag=Trader] run data modify storage asset:temp 8805.ID set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].TraderData.ID
    execute if entity @s[tag=CursedArtifact] run function asset:artifact/8805.super_book_of_all-seeing/trigger/see_world_asset/get_island_data
    execute if entity @s[tag=Teleporter] run data modify storage asset:temp 8805 set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].TeleporterData
    execute if entity @s[tag=Teleporter] run function asset:artifact/8805.super_book_of_all-seeing/trigger/see_world_asset/get_teleporter_data.m with storage asset:temp 8805

# 名前 + ID
    execute if entity @s[tag=Spawner] run data modify storage asset:temp 8805.Name set value "スポナー"
    execute if entity @s[tag=ContainerMarker] run function asset:artifact/8805.super_book_of_all-seeing/trigger/see_world_asset/get_container_name.m with storage asset:temp 8805
    execute if entity @s[tag=Trader] run data modify storage asset:temp 8805.Name set value '{"selector":"@s"}'
    execute if entity @s[tag=CursedArtifact] run data modify storage asset:temp 8805.Name set value "呪われた神器"
    execute if entity @s[tag=Teleporter] run data modify storage asset:temp 8805.Name set value "テレポーター"
    tellraw @p[tag=this] [{"text":"\n\n[","color":"white"},{"text":"\u0002","font":"space"},{"storage":"asset:temp","nbt":"8805.Name","interpret":true},{"text":"\u0002","font":"space"},{"text":"]","color":"white"},{"text":"\u0005","font":"space"},{"translate":"<ID:%1$s>","color":"gray","with":[{"storage":"asset:temp","nbt":"8805.ID"}]}]

# スポナー限定
    # 体力
        execute if entity @s[tag=Spawner] run tellraw @p[tag=this] {"text":"","extra":[{"text":"\u0002","font":"space"},{"text":"◆"},{"text":"\u0002","font":"space"},{"text":"体力"}]}
        execute if entity @s[tag=Spawner] run tellraw @p[tag=this] {"text":"","extra":[{"storage":"global","nbt":"Icon.FrameWhite","interpret":true},{"text":"♡","font":"artifact/1/info"},{"text":"\u0002","font":"space"},{"score":{"name":"@s","objective":"SpawnerHP"}},{"text":"\u0002","font":"space"},{"text":"/"},{"text":"\u0002","font":"space"},{"storage":"asset:temp","nbt":"8805.MaxHP"}]}
    # プレイヤー検知範囲
        execute if entity @s[tag=Spawner] run tellraw @p[tag=this] {"text":"\n","extra":[{"text":"\u0002","font":"space"},{"text":"◆"},{"text":"\u0002","font":"space"},{"text":"プレイヤー検知範囲"}]}
        execute if entity @s[tag=Spawner] run tellraw @p[tag=this] {"storage":"asset:temp","nbt":"8805.RequiredPlayerRange"}
    # スポーンするMob
        # SpawnPotentialsの要素数を取得
            execute if entity @s[tag=Spawner] store result storage asset:temp 8805.PrintSpawnPotentials.RecursionCount byte 1 run data get storage asset:temp 8805.SpawnPotentials
        # 表示
            execute if entity @s[tag=Spawner] run tellraw @p[tag=this] {"text":"\n","extra":[{"text":"\u0002","font":"space"},{"text":"◆"},{"text":"\u0002","font":"space"},{"text":"スポーンするMob(ホバーで詳細を表示)"}]}
            execute if entity @s[tag=Spawner] run function asset:artifact/8805.super_book_of_all-seeing/trigger/see_world_asset/print_spawn_potentials.m with storage asset:temp 8805.PrintSpawnPotentials

# 報酬コンテナ限定
    # LootTable
        execute if entity @s[tag=ContainerMarker] run tellraw @p[tag=this] {"text":"\n","extra":[{"text":"\u0002","font":"space"},{"text":"◆"},{"text":"\u0002","font":"space"},{"text":"LootTable"}]}
        execute if entity @s[tag=ContainerMarker] run tellraw @p[tag=this] {"storage":"asset:temp","nbt":"8805.LootTable"}

# 呪われた神器限定
    # 状態
        execute if entity @s[tag=CursedArtifact] run tellraw @p[tag=this] {"text":"","extra":[{"text":"\u0002","font":"space"},{"text":"◆"},{"text":"\u0002","font":"space"},{"text":"状態"}]}
        execute if entity @s[tag=CursedArtifact] run tellraw @p[tag=this] {"storage":"asset:temp","nbt":"8805.DispelPhaseText"}
    # 出現する天使
        execute if entity @s[tag=CursedArtifact] run tellraw @p[tag=this] {"text":"\n","extra":[{"text":"\u0002","font":"space"},{"text":"◆"},{"text":"\u0002","font":"space"},{"text":"出現する天使"}]}
        execute if entity @s[tag=CursedArtifact] run tellraw @p[tag=this] {"storage":"asset:temp","nbt":"8805.Angel","interpret":true}
    # 読み込まれるデータパック
        execute if entity @s[tag=CursedArtifact] run tellraw @p[tag=this] {"text":"\n","extra":[{"text":"\u0002","font":"space"},{"text":"◆"},{"text":"\u0002","font":"space"},{"text":"読み込まれるデータパック"}]}
        execute if entity @s[tag=CursedArtifact] run tellraw @p[tag=this] {"storage":"asset:temp","nbt":"8805.BossDatapack"}    

# テレポーター限定
    # 状態
        execute if entity @s[tag=Teleporter] run tellraw @p[tag=this] {"text":"","extra":[{"text":"\u0002","font":"space"},{"text":"◆"},{"text":"\u0002","font":"space"},{"text":"状態"}]}
        execute if entity @s[tag=Teleporter] run tellraw @p[tag=this] {"storage":"asset:temp","nbt":"8805.ActivationStateText"}
    # GroupIDs
        execute if entity @s[tag=Teleporter] run tellraw @p[tag=this] {"text":"\n","extra":[{"text":"\u0002","font":"space"},{"text":"◆"},{"text":"\u0002","font":"space"},{"text":"GroupIDs"}]}
        execute if entity @s[tag=Teleporter] run tellraw @p[tag=this] {"storage":"asset:temp","nbt":"8805.GroupIDs"}

# リセット(Mobのregisterにアクセスする場合があるため)
    data remove storage asset:mob ExtendsSafe
    data remove storage asset:mob IsAbstract
    data remove storage asset:mob HandItems
    data remove storage asset:mob ArmorItems
    data remove storage asset:mob Attributes
    data remove storage asset:mob ID
    data remove storage asset:mob Type
    data remove storage asset:mob Interferable
    data remove storage asset:mob IsForwardTarget
    data remove storage asset:mob Name
    data remove storage asset:mob Lore
    data remove storage asset:mob Weapon
    data remove storage asset:mob WeaponDropChances
    data remove storage asset:mob Armor
    data remove storage asset:mob ArmorDropChances
    data remove storage asset:mob Health
    data remove storage asset:mob AttackDamage
    data remove storage asset:mob Defense
    data remove storage asset:mob SpecialDefense
    data remove storage asset:mob Speed
    data remove storage asset:mob FollowRange
    data remove storage asset:mob KnockBackResist
    data remove storage asset:mob Resist
    data remove storage asset:mob Field
    data remove storage asset:mob FieldOverride
