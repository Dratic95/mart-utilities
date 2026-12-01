# Moves up to max_stock items from the main hand into the new listing.
# Input: $count (held). Output: $take.

scoreboard players operation $take mt.tmp = $count mt.tmp
execute if score $take mt.tmp > #shop.stock mt.cfg run scoreboard players operation $take mt.tmp = #shop.stock mt.cfg
execute store result storage mart:tmp lst.stock int 1 run scoreboard players get $take mt.tmp
scoreboard players operation $rest mt.tmp = $count mt.tmp
scoreboard players operation $rest mt.tmp -= $take mt.tmp
function mart_shop:inv/set_hand
