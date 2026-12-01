execute unless score $nhit mt.tmp matches -1 run return 0
function mart_claim:lookup/rights
execute if score $o mt.tmp matches -1 run return 0
execute if score $o mt.tmp = $cme mt.tmp run return 0
execute if score $o mt.tmp = $cteam mt.tmp run return 0
execute if score $tr mt.tmp matches 1 run return 0
scoreboard players operation $nhit mt.tmp = $o mt.tmp
