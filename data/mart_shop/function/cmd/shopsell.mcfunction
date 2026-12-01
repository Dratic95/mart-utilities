# mart_shop:cmd/shopsell
# /trigger shopsell set <price>  -> list the held item at your nearest shop
# /trigger shopsell              -> same, but asks for the price first

scoreboard players operation $in mt.tmp = @s shopsell
scoreboard players set @s shopsell 0
scoreboard players enable @s shopsell
execute unless score #on.shop mt.cfg matches 1 run return run function mart:util/disabled

execute if score $in mt.tmp matches 1 run return run function mart_shop:owner/ask_sell_price
scoreboard players operation $price mt.tmp = $in mt.tmp
function mart_shop:owner/sell_held
