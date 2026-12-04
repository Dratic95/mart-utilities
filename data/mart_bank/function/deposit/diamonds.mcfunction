# mart_bank:deposit/diamonds
# Deposits $n diamonds (0 = every diamond carried). Input: $n.
# Context: as the player.

scoreboard players operation $per mt.tmp = #bank.dia mt.cfg
data modify storage mart:tmp dp set value {item:"minecraft:diamond",kind:"diamonds"}
function mart_bank:deposit/run
