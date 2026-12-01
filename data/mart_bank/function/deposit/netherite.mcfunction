# mart_bank:deposit/netherite
# Deposits $n netherite ingots (0 = every ingot carried). Input: $n.
# Worth #bank.neth MB each (settings.bank.netherite_value, default 10).
# Logged as history kind 12.
# Context: as the player.

scoreboard players operation $per mt.tmp = #bank.neth mt.cfg
data modify storage mart:tmp dp set value {item:"minecraft:netherite_ingot",kind:"netherite ingots",k:12}
function mart_bank:deposit/run
