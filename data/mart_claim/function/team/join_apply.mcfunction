# mart_claim:team/join_apply
# -----------------------------------------------------------------------------
# Adds player tj.p to team tj.t with role tj.r. Every chunk they own becomes
# team land: owner = the team, "by" = them, and chunks without their own
# rules take the team's rules. Input: mart:tmp tj {t, o (= t), p, r}.
# -----------------------------------------------------------------------------

function mart_claim:team/member_add with storage mart:tmp tj
# The team's land rules, for chunks that follow the land rules
function mart_claim:util/owner_rules with storage mart:tmp tj
data modify storage mart:tmp dne set value 0b
function mart_claim:team/owner_ne with storage mart:tmp tj
data modify storage mart:tmp dl set value []
function mart_claim:team/list_personal with storage mart:tmp tj
scoreboard players set $tjk mt.tmp 0
execute if data storage mart:tmp dl[0] run function mart_claim:team/join_step
scoreboard players operation $tjc mt.tmp = $tjk mt.tmp
function mart_claim:team/join_counts with storage mart:tmp tj
execute store result score $tjp mt.tmp run data get storage mart:tmp tj.p
function mart_claim:team/sync_id
# A region rebuild in progress works from copies of the chunk lists: start it
# again so the moved chunks are counted once, under the team (review fix,
# teams loop 1).
execute if data storage mart_claim:data rebuild run function mart_claim:util/regions_rebuild
function mart_claim:util/bump
# Over the pool now? Starts or ends the grace period.
execute store result score $own mt.tmp run data get storage mart:tmp tj.t
function mart_claim:team/over_check
