# mart_shop:inv/deliver
# -----------------------------------------------------------------------------
# Hands $give copies of mart:tmp tpl to @s as item entities at their feet,
# owned by them (nobody else can pick them up) and with no pickup delay.
# Stacks never exceed $hint, a stack size already seen for this exact item,
# so an item can never end up over-stacked.
# Input: mart:tmp tpl, $give, $hint. Context: as/at the receiving player.
# -----------------------------------------------------------------------------

execute unless score $hint mt.tmp matches 1.. run scoreboard players set $hint mt.tmp 1
data modify storage mart:tmp dv set value {}
data modify storage mart:tmp dv.uuid set from entity @s UUID
execute if score $give mt.tmp matches 1.. run function mart_shop:inv/deliver_step
