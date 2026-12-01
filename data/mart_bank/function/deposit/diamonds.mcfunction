# mart_bank:deposit/diamonds
# Deposits $n diamonds (0 = every diamond carried). Input: $n.
# Context: as the player.

scoreboard players set $per mt.tmp 1
data modify storage mart:tmp dp set value {item:"minecraft:diamond",kind:"diamonds"}
function mart_bank:deposit/run
