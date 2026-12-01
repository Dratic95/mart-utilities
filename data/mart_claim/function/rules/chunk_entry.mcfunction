# mart_claim:rules/chunk_entry - may visitors enter this chunk ($arg 1 yes, 0 no)?
execute unless score $arg mt.tmp matches 0..1 run return run function mart:util/stale
execute unless function mart_claim:rules/chunk_load run return 0
execute if score $arg mt.tmp matches 1 run data modify storage mart:tmp dne set value 0b
execute if score $arg mt.tmp matches 0 run data modify storage mart:tmp dne set value 1b
function mart_claim:rules/chunk_write_ne with storage mart:tmp cw
function mart_claim:rules/chunk_save
