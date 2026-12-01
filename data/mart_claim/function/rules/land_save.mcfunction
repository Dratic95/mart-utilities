# mart_claim:rules/land_save
# Stores $v as the default visitor rights of land cw.o and copies it to every
# chunk of that land that has no rules of its own.

function mart_claim:util/owner_init with storage mart:tmp cw
function mart_claim:rules/land_write with storage mart:tmp cw
# owner_rules (after land_write) gives the new $v and mart:tmp dne (the entry
# rule) for the chunks below.
function mart_claim:util/owner_rules with storage mart:tmp cw
data modify storage mart:tmp dl set value []
function mart_claim:rules/default_list with storage mart:tmp cw
execute if data storage mart:tmp dl[0] run function mart_claim:rules/default_step
function mart_claim:util/bump
scoreboard players set $k mt.tmp 101
scoreboard players set $na mt.tmp 0
scoreboard players set $nb mt.tmp 0
function mart_claim:util/notify
function mart_claim:rules/land_show
