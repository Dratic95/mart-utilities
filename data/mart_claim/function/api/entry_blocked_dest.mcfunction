# mart_claim:api/entry_blocked_dest
# Teleports: 1 if mart:tmp dest.{dim,bx,bz} is on land that keeps @s out.
execute if entity @s[tag=mt.bypass] run return 0
function mart_claim:api/rights_dest
execute if score $deny mt.tmp matches 1 run return 1
return 0
