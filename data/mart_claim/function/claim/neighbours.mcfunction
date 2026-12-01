# mart_claim:claim/neighbours
# $nhit = an owner of one of the 8 chunks around the selected one who is not
# @s and doesn't trust @s (-1 if there is none).

scoreboard players operation $qx mt.tmp = @s mt.cl_sx
scoreboard players operation $qz mt.tmp = @s mt.cl_sz
scoreboard players remove $qx mt.tmp 1
function mart_claim:claim/neighbour
scoreboard players remove $qz mt.tmp 1
function mart_claim:claim/neighbour
scoreboard players add $qx mt.tmp 1
function mart_claim:claim/neighbour
scoreboard players add $qx mt.tmp 1
function mart_claim:claim/neighbour
scoreboard players add $qz mt.tmp 1
function mart_claim:claim/neighbour
scoreboard players add $qz mt.tmp 1
function mart_claim:claim/neighbour
scoreboard players remove $qx mt.tmp 1
function mart_claim:claim/neighbour
scoreboard players remove $qx mt.tmp 1
function mart_claim:claim/neighbour
