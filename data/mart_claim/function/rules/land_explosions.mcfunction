# mart_claim:rules/land_explosions - $arg 1 lets explosions hurt the land, 0 blocks them.
execute unless score $arg mt.tmp matches 0..1 run return run function mart:util/stale
execute unless function mart_claim:rules/land_load run return 0
function mart_claim:util/owner_init with storage mart:tmp cw
execute if score $arg mt.tmp matches 0 run function mart_claim:rules/boom_off with storage mart:tmp cw
execute if score $arg mt.tmp matches 1 run function mart_claim:rules/boom_on with storage mart:tmp cw
scoreboard players set $k mt.tmp 103
scoreboard players operation $na mt.tmp = $arg mt.tmp
scoreboard players set $nb mt.tmp 0
function mart_claim:util/notify
function mart_claim:util/owner_rules with storage mart:tmp cw
function mart_claim:rules/land_show
