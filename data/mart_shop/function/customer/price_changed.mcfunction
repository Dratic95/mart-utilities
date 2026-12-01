# mart_shop:customer/price_changed
# The listing's price changed since @s opened it: nothing is charged or taken.
# Offers to open the listing again with the new price. Input: $slot.
# Context: as the player.

scoreboard players operation $c mt.tmp = $slot mt.tmp
scoreboard players add $c mt.tmp 21200000
data modify storage mart:tmp pc set value {}
execute store result storage mart:tmp pc.code int 1 run scoreboard players get $c mt.tmp
function mart_shop:customer/price_changed_show with storage mart:tmp pc
