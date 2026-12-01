# mart_bank:deposit/blocks
# Deposits $n diamond blocks (0 = all carried). Input: $n.

scoreboard players operation $per mt.tmp = #bank.block mt.cfg
data modify storage mart:tmp dp set value {item:"minecraft:diamond_block",kind:"diamond blocks"}
function mart_bank:deposit/run
