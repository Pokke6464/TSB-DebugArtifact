#> asset:artifact/8805.super_book_of_all-seeing/trigger/see_player/value_to_per/plus.m
# @input args
#   Value : int
#   Decimal : int
#   Type : String
# @within function asset:artifact/8805.super_book_of_all-seeing/trigger/see_player/calc/**

$data modify storage asset:temp 8805.$(Type) set value '{"text":"+$(Value).$(Decimal)%","color":"green"}'
