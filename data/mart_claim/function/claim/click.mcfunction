# mart_claim:claim/click - [Claim here] ($arg 0) or [Claim this chunk] ($arg 1).
execute unless score $arg mt.tmp matches 0..1 run return run function mart:util/stale
execute if score $arg mt.tmp matches 0 run function mart_claim:util/select_here
function mart_claim:claim/try
