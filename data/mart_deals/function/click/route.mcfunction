# mart_deals:click/route
# Routes deal menu clicks. Input: $act (300-399), $arg.

scoreboard players operation $v mt.tmp = $arg mt.tmp
execute if score $act mt.tmp matches 300 run return run function mart_deals:menu
execute if score $act mt.tmp matches 301 run return run function mart_deals:coupon/start
execute if score $act mt.tmp matches 302 run return run function mart_deals:coupon/value
execute if score $act mt.tmp matches 303 run return run function mart_deals:coupon/ask_value
execute if score $act mt.tmp matches 304 run return run function mart_deals:coupon/scope
execute if score $act mt.tmp matches 305 run return run function mart_deals:coupon/create
execute if score $act mt.tmp matches 310 run return run function mart_deals:discount/list
execute if score $act mt.tmp matches 311 run return run function mart_deals:discount/pick
execute if score $act mt.tmp matches 312 run return run function mart_deals:discount/scope
execute if score $act mt.tmp matches 313 run return run function mart_deals:discount/type
execute if score $act mt.tmp matches 314 run return run function mart_deals:discount/ask_pct
execute if score $act mt.tmp matches 315 run return run function mart_deals:discount/save
execute if score $act mt.tmp matches 316 run return run function mart_deals:discount/revoke
execute if score $act mt.tmp matches 317 run return run function mart_deals:discount/ask_id
execute if score $act mt.tmp matches 318 run return run function mart_deals:discount/pick_menu
function mart:util/stale
