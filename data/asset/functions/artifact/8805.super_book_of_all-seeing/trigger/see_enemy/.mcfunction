#> asset:artifact/8805.super_book_of_all-seeing/trigger/see_enemy/
#
# 実行者の情報を表示
#
# @within function asset:artifact/8805.super_book_of_all-seeing/trigger/3.main

# VFX
    execute at @s run particle minecraft:enchant ~ ~1 ~ 0.2 0.5 0.2 0 100
    execute at @s run particle minecraft:instant_effect ~ ~1 ~ 0.2 0.5 0.2 0 5

# 名前 + MobID
    execute if entity @s[tag=!ExtendedCollision] run function asset:artifact/8805.super_book_of_all-seeing/trigger/see_enemy/get_id
    execute if entity @s[tag= ExtendedCollision] run function api:mob/apply_to_forward_target/with_idempotent.m {CB:"asset:artifact/8805.super_book_of_all-seeing/trigger/see_enemy/get_id",IsForwardedOnly:true}
    tellraw @p[tag=this] [{"text":"\n[","color":"white"},{"text":"\u0002","font":"space"},{"selector":"@s"},{"text":"\u0002","font":"space"},{"text":"]","color":"white"},{"text":"\u0005","font":"space"},{"translate":"<ID:%1$s>","color":"gray","with":[{"storage":"asset:temp","nbt":"8805.MobID"}]}]

# Lore
    function api:mob/lore/get
    tellraw @p[tag=this] {"text":"","extra":[{"text":"\u0002","font":"space"},{"text":"◆"},{"text":"\u0002","font":"space"},{"text":"詳細情報"}]}
    execute if data storage api: Return.Lore run tellraw @p[tag=this] {"storage":"api:","nbt":"Return.Lore[]","interpret":true,"separator":"\n"}
    execute unless data storage api: Return.Lore run tellraw @p[tag=this] {"text":"詳細不明","color":"gray"}

# 体力
    tellraw @p[tag=this] {"text":"","extra":[{"text":"\u0002","font":"space"},{"text":"◆"},{"text":"\u0002","font":"space"},{"text":"体力"}]}
    function api:mob/get_health_percent
    execute store result storage asset:temp 8805.Args.HealthPer int 1 run data get storage api: Return.HealthPer 100
    execute if entity @s[tag=!Uninterferable] run function asset:artifact/8805.super_book_of_all-seeing/trigger/see_enemy/print_health_line/
    # execute if entity @s[tag= Enemy.Boss,tag=!Uninterferable] run tellraw @p[tag=this] {"text":"","extra":[{"storage":"global","nbt":"Icon.FrameWhite","interpret":true},{"text":"♡","font":"artifact/1/info"},{"text":"\u0002","font":"space"},{"text":"???"},{"text":"\u0002","font":"space"},{"text":"/"},{"text":"\u0002","font":"space"},{"text":"???"},{"text":" ("},{"storage":"asset:temp","nbt":"8805.Args.HealthPer"},{"text":"%)"}]}

# 物理耐性取得
    function api:modifier/defense/physical/get
    data modify storage asset:temp 8805.Def set from storage api: Return.Defense.Physical
    function asset:artifact/8805.super_book_of_all-seeing/trigger/see_enemy/get_defense_info
    data modify storage asset:temp 8805.PhysicalDefense set from storage asset:temp 8805.Def
    data remove storage asset:temp 8805.Def
    # Returnからfやdを取り除いた物を保存
        data modify storage asset:temp 8805.Debug.PhysicalDefense set string storage api: Return.Defense.Physical 0 -1
        execute if data storage asset:temp 8805.Debug{PhysicalDefense:""} run data modify storage asset:temp 8805.Debug.PhysicalDefense set from storage api: Return.Defense.Physical
        execute unless data storage asset:temp 8805.Debug.PhysicalDefense run data modify storage asset:temp 8805.Debug.PhysicalDefense set value "1.0?"
# 魔法耐性取得
    function api:modifier/defense/magic/get
    data modify storage asset:temp 8805.Def set from storage api: Return.Defense.Magic
    function asset:artifact/8805.super_book_of_all-seeing/trigger/see_enemy/get_defense_info
    data modify storage asset:temp 8805.MagicDefense set from storage asset:temp 8805.Def
    data remove storage asset:temp 8805.Def
    # Returnからfやdを取り除いた物を保存
        data modify storage asset:temp 8805.Debug.MagicDefense set string storage api: Return.Defense.Magic 0 -1
        execute if data storage asset:temp 8805.Debug{MagicDefense:""} run data modify storage asset:temp 8805.Debug.MagicDefense set from storage api: Return.Defense.Magic
        execute unless data storage asset:temp 8805.Debug.MagicDefense run data modify storage asset:temp 8805.Debug.MagicDefense set value "1.0?"
# 炎耐性取得
    function api:modifier/defense/fire/get
    data modify storage asset:temp 8805.Def set from storage api: Return.Defense.Fire
    function asset:artifact/8805.super_book_of_all-seeing/trigger/see_enemy/get_defense_info
    data modify storage asset:temp 8805.FireDefense set from storage asset:temp 8805.Def
    data remove storage asset:temp 8805.Def
    # Returnからfやdを取り除いた物を保存
        data modify storage asset:temp 8805.Debug.FireDefense set string storage api: Return.Defense.Fire 0 -1
        execute if data storage asset:temp 8805.Debug{FireDefense:""} run data modify storage asset:temp 8805.Debug.FireDefense set from storage api: Return.Defense.Fire
        execute unless data storage asset:temp 8805.Debug.FireDefense run data modify storage asset:temp 8805.Debug.FireDefense set value "1.0?"
# 水耐性取得
    function api:modifier/defense/water/get
    data modify storage asset:temp 8805.Def set from storage api: Return.Defense.Water
    function asset:artifact/8805.super_book_of_all-seeing/trigger/see_enemy/get_defense_info
    data modify storage asset:temp 8805.WaterDefense set from storage asset:temp 8805.Def
    data remove storage asset:temp 8805.Def
    # Returnからfやdを取り除いた物を保存
        data modify storage asset:temp 8805.Debug.WaterDefense set string storage api: Return.Defense.Water 0 -1
        execute if data storage asset:temp 8805.Debug{WaterDefense:""} run data modify storage asset:temp 8805.Debug.WaterDefense set from storage api: Return.Defense.Water
        execute unless data storage asset:temp 8805.Debug.WaterDefense run data modify storage asset:temp 8805.Debug.WaterDefense set value "1.0?"
# 雷耐性取得
    function api:modifier/defense/thunder/get
    data modify storage asset:temp 8805.Def set from storage api: Return.Defense.Thunder
    function asset:artifact/8805.super_book_of_all-seeing/trigger/see_enemy/get_defense_info
    data modify storage asset:temp 8805.ThunderDefense set from storage asset:temp 8805.Def
    data remove storage asset:temp 8805.Def
    # Returnからfやdを取り除いた物を保存
        data modify storage asset:temp 8805.Debug.ThunderDefense set string storage api: Return.Defense.Thunder 0 -1
        execute if data storage asset:temp 8805.Debug{ThunderDefense:""} run data modify storage asset:temp 8805.Debug.ThunderDefense set from storage api: Return.Defense.Thunder
        execute unless data storage asset:temp 8805.Debug.ThunderDefense run data modify storage asset:temp 8805.Debug.ThunderDefense set value "1.0?"

# 耐性表示
    tellraw @p[tag=this] {"text":"","extra":[{"text":"\u0002","font":"space"},{"text":"◆"},{"text":"\u0002","font":"space"},{"text":"弱点"},{"text":"["},{"text":"+","font":"artifact/1/info"},{"text":"]"},{"text":"\u0002","font":"space"},{"text":"/"},{"text":"\u0002","font":"space"},{"text":"耐性"},{"text":"["},{"text":"-","font":"artifact/1/info"},{"text":"]"}]}
    tellraw @p[tag=this] [{"storage":"global","nbt":"Icon.FrameWhite","interpret":true}, {"storage":"global","nbt":"Icon.Attack.Physical","interpret":true}, {"storage":"asset:temp","nbt":"8805.PhysicalDefense","interpret":true}, {"translate":"(×%1$s)","color":"gray","interpret":false,"font":"default","with":[{"storage":"asset:temp","nbt":"8805.Debug.PhysicalDefense"}]}, {"text":"\u0002","font":"space"}, {"text":"|","font":"default"}, {"text":"\u0002","font":"space"}, {"storage":"global","nbt":"Icon.FrameWhite","interpret":true}, {"storage":"global","nbt":"Icon.Attack.Magic","interpret":true}, {"storage":"asset:temp","nbt":"8805.MagicDefense","interpret":true}, {"translate":"(×%1$s)","color":"gray","font":"default","with":[{"storage":"asset:temp","nbt":"8805.Debug.MagicDefense"}]}]
    tellraw @p[tag=this] [{"storage":"global","nbt":"Icon.FrameWhite","interpret":true}, {"storage":"global","nbt":"Icon.Attack.Fire","interpret":true}, {"storage":"asset:temp","nbt":"8805.FireDefense","interpret":true}, {"translate":"(×%1$s)","color":"gray","font":"default","with":[{"storage":"asset:temp","nbt":"8805.Debug.FireDefense"}]}, {"text":"\u0002","font":"space"}, {"text":"|","font":"default"}, {"text":"\u0002","font":"space"}, {"storage":"global","nbt":"Icon.FrameWhite","interpret":true}, {"storage":"global","nbt":"Icon.Attack.Water","interpret":true}, {"storage":"asset:temp","nbt":"8805.WaterDefense","interpret":true}, {"translate":"(×%1$s)","color":"gray","font":"default","with":[{"storage":"asset:temp","nbt":"8805.Debug.WaterDefense"}]}, {"text":"\u0002","font":"space"}, {"text":"|","font":"default"}, {"text":"\u0002","font":"space"}, {"storage":"global","nbt":"Icon.FrameWhite","interpret":true}, {"storage":"global","nbt":"Icon.Attack.Thunder","interpret":true}, {"storage":"asset:temp","nbt":"8805.ThunderDefense","interpret":true}, {"translate":"(×%1$s)","color":"gray","font":"default","with":[{"storage":"asset:temp","nbt":"8805.Debug.ThunderDefense"}]}]

# エフェクト
    function asset:artifact/8805.super_book_of_all-seeing/trigger/common/construct_effect_messages/
    tellraw @p[tag=this] {"text":"","extra":[{"text":"\u0002","font":"space"},{"text":"◆"},{"text":"\u0002","font":"space"},{"text":"エフェクト"}]}
    execute unless data storage asset:temp 8805.EffectMessages[0] run tellraw @p[tag=this] [{"text":"付与無し"}]
    execute if data storage asset:temp 8805.EffectMessages[0] run tellraw @p[tag=this] [{"storage":"asset:temp","nbt":"8805.EffectMessages[]","interpret":true,"separator":"\n"}]
