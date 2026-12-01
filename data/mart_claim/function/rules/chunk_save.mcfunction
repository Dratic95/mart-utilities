# Stores $v as the chunk's own rules (mart:tmp cw), tells a moderated owner,
# shows the editor again.
function mart_claim:rules/chunk_write with storage mart:tmp cw
function mart_claim:util/bump
scoreboard players set $k mt.tmp 102
execute store result score $na mt.tmp run data get storage mart:tmp cw.x
execute store result score $nb mt.tmp run data get storage mart:tmp cw.z
function mart_claim:util/notify
function mart_claim:rules/chunk_show
