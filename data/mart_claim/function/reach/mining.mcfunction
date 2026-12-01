# mart_claim:reach/mining
# $rk 0: mining speed x0. The server works mining progress out itself, so
# nothing breaks, not even blocks that normally break instantly.

attribute @s minecraft:player.block_break_speed modifier remove mart:claim_break
execute if score $rk mt.tmp matches 0 run attribute @s minecraft:player.block_break_speed modifier add mart:claim_break -1 add_multiplied_total
scoreboard players operation @s mt.cl_ak = $rk mt.tmp
function mart_claim:reach/tag
