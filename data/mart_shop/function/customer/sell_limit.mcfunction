# Applies the per-player sell limit. Output: $max lowered, $sold, $until.

data modify storage mart:tmp sl set value {}
execute store result storage mart:tmp sl.p int 1 run scoreboard players get $me mt.tmp
function mart_shop:customer/sell_limit_load with storage mart:tmp sl
execute store result score $su mt.tmp run data get storage mart:tmp sl.e.until
# An entry from an earlier window no longer counts.
execute if data storage mart:tmp sl.e if score $su mt.tmp > #now mt.tmp store result score $sold mt.tmp run data get storage mart:tmp sl.e.n
execute if data storage mart:tmp sl.e if score $su mt.tmp > #now mt.tmp run scoreboard players operation $until mt.tmp = $su mt.tmp
scoreboard players operation $left mt.tmp = $limit mt.tmp
scoreboard players operation $left mt.tmp -= $sold mt.tmp
execute if score $max mt.tmp > $left mt.tmp run scoreboard players operation $max mt.tmp = $left mt.tmp
