# mart_deals:amount - numbers typed for deal prompts. Input: $await, $num.

scoreboard players operation $v mt.tmp = $num mt.tmp
execute if score $await mt.tmp matches 303 run return run function mart_deals:coupon/value
execute if score $await mt.tmp matches 314 run return run function mart_deals:discount/type
execute if score $await mt.tmp matches 317 run return run function mart_deals:discount/pick
function mart:util/stale
