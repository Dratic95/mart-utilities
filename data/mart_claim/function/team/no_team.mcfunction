# 1 if @s is not in a team.
function mart_claim:team/my
execute if score $tmy mt.tmp matches 1000001.. run return 0
return 1
