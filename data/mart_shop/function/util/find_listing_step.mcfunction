# Compares fl[0] with tpl, stops on a match, otherwise recurses.

data modify storage mart:tmp cmp set from storage mart:tmp fl[0].item
data remove storage mart:tmp cmp.count
execute store success score $diff mt.tmp run data modify storage mart:tmp cmp set from storage mart:tmp tpl
execute if score $diff mt.tmp matches 0 store result score $found mt.tmp run return run data get storage mart:tmp fl[0].slot
data remove storage mart:tmp fl[0]
execute if data storage mart:tmp fl[0] run function mart_shop:util/find_listing_step
