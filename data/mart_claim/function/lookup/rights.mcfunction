# mart_claim:lookup/rights
# -----------------------------------------------------------------------------
# Rights of viewer $cme (team $cteam) in chunk $qx $qz (dimension prepared by
# lookup/setup). Output: $perm 0-5 (5 = everything), $o owner (-1 wilderness,
# 0 server, 1000001+ a team), $tr 1 if the owner trusts the viewer, $deny 1 if
# the land keeps the viewer out, mart:tmp ce the chunk record.
# The owner, their team and the wilderness always get 5. Anyone else gets the
# chunk's visitor rights merged with their trust entry; visitors without a
# trust entry are kept out when the chunk says so (ne:1b).
# -----------------------------------------------------------------------------

execute store result storage mart:tmp rq.x int 1 run scoreboard players get $qx mt.tmp
execute store result storage mart:tmp rq.z int 1 run scoreboard players get $qz mt.tmp
function mart_claim:lookup/chunk with storage mart:tmp rq
scoreboard players set $o mt.tmp -1
scoreboard players set $perm mt.tmp 5
scoreboard players set $tr mt.tmp 0
scoreboard players set $deny mt.tmp 0
execute unless data storage mart:tmp ce run return 0
execute store result score $o mt.tmp run data get storage mart:tmp ce.o
execute if score $o mt.tmp = $cme mt.tmp run return 0
execute if score $o mt.tmp = $cteam mt.tmp run return 0
execute store result score $perm mt.tmp run data get storage mart:tmp ce.v
scoreboard players set $t mt.tmp 0
execute if data storage mart:tmp tb run function mart_claim:lookup/trusted with storage mart:tmp ce
function mart_claim:util/merge
execute if data storage mart:tmp ce{ne:1b} if score $tr mt.tmp matches 0 run scoreboard players set $deny mt.tmp 1
