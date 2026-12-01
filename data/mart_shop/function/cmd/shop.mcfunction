# mart_shop:cmd/shop - /trigger shop opens "My shops".

scoreboard players set @s shop 0
scoreboard players enable @s shop
execute unless score #on.shop mt.cfg matches 1 run return run function mart:util/disabled
function mart_shop:owner/my_shops
