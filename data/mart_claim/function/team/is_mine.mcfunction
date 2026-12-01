# 1 if @s manages (mt.cl_as) the team they are in.
function mart_claim:team/my
execute if score $tmy mt.tmp matches 1000001.. if score @s mt.cl_as = $tmy mt.tmp run return 1
return 0
