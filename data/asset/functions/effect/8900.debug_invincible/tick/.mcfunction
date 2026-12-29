#> asset:effect/8900.debug_invincible/tick/
#
# Effectのtick処理
#
# @within function asset:effect/8900.debug_invincible/_/tick

# 演出
    execute if entity @s[tag=!PlayerShouldInvulnerable] run particle wax_off ~ ~0.1 ~ 0.4 0.1 0.4 3 1 force @a[distance=..16]

# 耐性付与
    effect give @s resistance 1 9 true
