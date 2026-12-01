# mart_shop:util/find_listing
# Looks for a listing of the loaded shop whose item equals mart:tmp tpl
# (an item compound without count). Output: $found = its slot, or 0.

scoreboard players set $found mt.tmp 0
data modify storage mart:tmp fl set from storage mart:tmp shop.listings
execute if data storage mart:tmp fl[0] run function mart_shop:util/find_listing_step
data remove storage mart:tmp fl
