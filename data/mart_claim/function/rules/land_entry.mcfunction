# mart_claim:rules/land_entry - may visitors enter the land ($arg 1 yes, 0 no)?
# Chunks with their own rules keep them.
execute unless score $arg mt.tmp matches 0..1 run return run function mart:util/stale
execute unless function mart_claim:rules/land_load run return 0
function mart_claim:util/owner_init with storage mart:tmp cw
execute if score $arg mt.tmp matches 1 run function mart_claim:rules/ne_off with storage mart:tmp cw
execute if score $arg mt.tmp matches 0 run function mart_claim:rules/ne_on with storage mart:tmp cw
function mart_claim:rules/land_save
