#> asset:artifact/8801.debug_artifact_beta/use/toggle_invincible
#
# 神器のメイン処理部
#
# @within function asset:artifact/8801.debug_artifact_beta/use/3.main

# 無敵化エフェクトが付与されているかどうかを検知
    data modify storage api: Argument.ID set value 8900
    function api:entity/mob/effect/get/from_id

# 無敵が付与されているなら解除しreturn
    execute if data storage api: Return.Effect run playsound disabled_sounds:item.armor.equip_leather player @a ~ ~ ~ 1 1
    execute if data storage api: Return.Effect run particle smoke ~ ~0.75 ~ 0.5 0.7 0.5 0.1 30
    execute if data storage api: Return.Effect run data modify storage api: Argument.ID set value 8900
    execute if data storage api: Return.Effect run return run function api:entity/mob/effect/remove/from_id

# 無敵が付与されていないなら無敵化
    playsound ogg:block.smithing_table.smithing_table2 player @a ~ ~ ~ 1 0.8
    particle electric_spark ~ ~0.75 ~ 0.5 0.7 0.5 1 30
    data modify storage api: Argument.ID set value 8900
    function api:entity/mob/effect/give
    function api:entity/mob/effect/reset
