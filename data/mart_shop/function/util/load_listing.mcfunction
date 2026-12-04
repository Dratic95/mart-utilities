# mart_shop:util/load_listing
# Copies listing $slot of the loaded shop into mart:tmp lst. Returns 1 if found.

data remove storage mart:tmp lst
data modify storage mart:tmp la set value {}
execute store result storage mart:tmp la.slot int 1 run scoreboard players get $slot mt.tmp
function mart_shop:util/load_listing_slot with storage mart:tmp la
execute unless data storage mart:tmp lst.slot run return 0
# Listings made before bundles have no per: one item for the price.
execute unless data storage mart:tmp lst.per run data modify storage mart:tmp lst.per set value 1
return 1
