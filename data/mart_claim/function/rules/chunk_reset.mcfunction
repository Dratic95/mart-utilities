# mart_claim:rules/chunk_reset - [Use land rules]: the chunk follows the owner's defaults again.
execute unless function mart_claim:rules/chunk_load run return 0
function mart_claim:util/owner_rules with storage mart:tmp cw
function mart_claim:rules/chunk_unset with storage mart:tmp cw
function mart_claim:util/bump
scoreboard players set $k mt.tmp 102
execute store result score $na mt.tmp run data get storage mart:tmp cw.x
execute store result score $nb mt.tmp run data get storage mart:tmp cw.z
function mart_claim:util/notify
function mart_claim:rules/chunk_show
