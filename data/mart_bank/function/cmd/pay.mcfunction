# mart_bank:cmd/pay
# /trigger pay           -> pick an online player
# /trigger pay set <id>  -> pay player #id (works while they're offline too)

scoreboard players operation $in mt.tmp = @s pay
scoreboard players set @s pay 0
scoreboard players enable @s pay
execute unless score #on.bank mt.cfg matches 1 run return run function mart:util/disabled

execute if score $in mt.tmp matches 1 run return run function mart_bank:pay/menu
scoreboard players operation $target mt.tmp = $in mt.tmp
function mart_bank:pay/pick
