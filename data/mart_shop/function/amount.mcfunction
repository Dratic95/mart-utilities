# mart_shop:amount
# A number typed with /trigger amount for a shop prompt. Input: $await, $num.

execute if score $await mt.tmp matches 208 run return run function mart_shop:owner/set_price
execute if score $await mt.tmp matches 214 run scoreboard players operation $qty mt.tmp = $num mt.tmp
execute if score $await mt.tmp matches 214 run return run function mart_shop:customer/buy
execute if score $await mt.tmp matches 216 run return run function mart_shop:owner/set_buyback
execute if score $await mt.tmp matches 219 run return run function mart_shop:owner/set_limit
execute if score $await mt.tmp matches 228 run return run function mart_shop:owner/set_per
execute if score $await mt.tmp matches 230 run scoreboard players operation $price mt.tmp = $num mt.tmp
execute if score $await mt.tmp matches 230 run return run function mart_shop:owner/sell_held
function mart:util/stale
