# mart_bank:deposit/netherite_blocks
# Deposits $n netherite blocks (0 = every block carried). Input: $n.
# Worth #bank.nblock MB each (settings.bank.netherite_block_value, default 90).
# Logged as history kind 12, like netherite ingots.
# Context: as the player.

scoreboard players operation $per mt.tmp = #bank.nblock mt.cfg
data modify storage mart:tmp dp set value {item:"minecraft:netherite_block",kind:"netherite blocks",k:12}
function mart_bank:deposit/run
