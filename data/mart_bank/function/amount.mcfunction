# mart_bank:amount
# Number typed with /trigger amount for a bank prompt. Input: $await, $num.

execute if score $await mt.tmp matches 103 run scoreboard players operation $n mt.tmp = $num mt.tmp
execute if score $await mt.tmp matches 103 run return run function mart_bank:deposit/diamonds
execute if score $await mt.tmp matches 105 run scoreboard players operation $n mt.tmp = $num mt.tmp
execute if score $await mt.tmp matches 105 run return run function mart_bank:deposit/netherite
execute if score $await mt.tmp matches 107 run scoreboard players operation $n mt.tmp = $num mt.tmp
execute if score $await mt.tmp matches 107 run return run function mart_bank:deposit/netherite_blocks
execute if score $await mt.tmp matches 112 run scoreboard players operation $amt mt.tmp = $num mt.tmp
execute if score $await mt.tmp matches 112 run return run function mart_bank:pay/set_amount
function mart:util/stale
