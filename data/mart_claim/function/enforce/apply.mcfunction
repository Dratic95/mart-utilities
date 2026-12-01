# mart_claim:enforce/apply
# Brings @s's modifiers in line with $rb, $rk, $re, touching only those that
# changed (each change is an attribute packet to the client).

execute unless score @s mt.cl_ab = $rb mt.tmp run function mart_claim:reach/block
execute unless score @s mt.cl_ak = $rk mt.tmp run function mart_claim:reach/mining
execute unless score @s mt.cl_ae = $re mt.tmp run function mart_claim:reach/entity
