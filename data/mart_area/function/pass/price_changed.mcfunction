# mart_area:pass/price_changed
# The pass price went up since @s looked: nothing was charged. Offers the pass
# view again. Input: $aid. Context: as the player.

scoreboard players operation $c mt.tmp = $aid mt.tmp
scoreboard players add $c mt.tmp 41000000
data modify storage mart:tmp pc set value {}
execute store result storage mart:tmp pc.code int 1 run scoreboard players get $c mt.tmp
function mart_area:pass/price_changed_show with storage mart:tmp pc
