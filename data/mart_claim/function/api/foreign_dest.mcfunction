# mart_claim:api/foreign_dest
# RTP: 1 if mart:tmp dest.{dim,bx,bz} is on land claimed by someone else.

function mart_claim:api/rights_dest
execute if score $o mt.tmp matches -1 run return 0
execute if score $o mt.tmp = @s mt.id run return 0
execute if score $o mt.tmp = $cteam mt.tmp run return 0
return 1
