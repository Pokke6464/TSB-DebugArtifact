#> asset:artifact/8801.debug_artifact_beta/melee/attack
#
# 神器のメイン処理部
#
# @within function asset:artifact/8801.debug_artifact_beta/melee/3.main

# 演出
    playsound entity.generic.explode player @a ~ ~ ~ 0.5 1.25
    particle large_smoke ~ ~0.25 ~ 0 0 0 1 10 force @a[distance=..32]
    particle explosion ~ ~0.25 ~ 0 0 0 0 1 force @a[distance=..32]

# 固定で9999.9ダメージを与える
    data modify storage api: Argument.Damage set value 9999.9f
    data modify storage api: Argument.AttackType set value "Physical"
    data modify storage api: Argument.ElementType set value "None"
    data modify storage api: Argument.FixedDamage set value 1b
    execute as @p[tag=this,distance=..10] run function api:damage/modifier
    function api:damage/
    function api:damage/reset
