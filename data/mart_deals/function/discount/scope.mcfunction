# mart_deals:discount/scope - Input: $v (0 = whole shop, else a slot).

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_deals:target/load
execute if score $ok mt.tmp matches 0 run return 0
execute unless score @s mt.w_p matches 1.. run return run function mart:util/stale
execute unless score @s mt.w_kind matches 1 run return run function mart:util/stale
execute unless score $v mt.tmp matches 0.. run return run function mart:util/stale
data modify storage mart:tmp args set value {}
execute store result storage mart:tmp args.slot int 1 run scoreboard players get $v mt.tmp
execute unless score $v mt.tmp matches 0 unless function mart_deals:discount/slot_exists run return run function mart:util/stale
scoreboard players operation @s mt.w_scope = $v mt.tmp
function mart_deals:discount/type_menu
