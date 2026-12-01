# mart_shop:inv/collect
# -----------------------------------------------------------------------------
# Removes up to $max items equal to mart:tmp tpl (an item without count)
# from @s's main inventory (slots 0-35) with a single NBT read.
# Output: $got (removed), $seen (largest matching stack seen).
# -----------------------------------------------------------------------------

scoreboard players set $got mt.tmp 0
scoreboard players set $seen mt.tmp 0
execute unless score $max mt.tmp matches 1.. run return 0
data modify storage mart:tmp cl set from entity @s Inventory
execute if data storage mart:tmp cl[0] run function mart_shop:inv/collect_step
data remove storage mart:tmp cl
