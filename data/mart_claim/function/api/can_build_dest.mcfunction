# mart_claim:api/can_build_dest
# Shop stalls and kiosks: 1 if @s may build on mart:tmp dest.{dim,bx,bz}.

execute if entity @s[tag=mt.bypass] run return 1
execute store result score $rr mt.tmp run function mart_claim:api/rights_dest
execute if score $rr mt.tmp matches 4.. run return 1
return 0
