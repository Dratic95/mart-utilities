# mart_shop:owner/set_admin_price - "Stop selling" on an admin listing ($num = 0).

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:owner/load_listing
execute if score $ok mt.tmp matches 0 run return 0
execute unless data storage mart:tmp shop{admin:1b} run return run function mart:util/stale
execute store result storage mart:tmp lst.price int 1 run scoreboard players get $num mt.tmp
function mart_shop:util/save_listing
function mart_shop:owner/listing_view
