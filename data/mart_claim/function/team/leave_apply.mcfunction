# mart_claim:team/leave_apply
# -----------------------------------------------------------------------------
# Takes player tj.p out of team tj.t: every chunk they claimed for the team
# is unclaimed and their allowance leaves the pool. The team keeps the rest of
# its land, even when that is now more than its pool (it can't claim more
# until it is back under). Output: $tjc chunks unclaimed.
# Input: mart:tmp tj {t, p}.
# -----------------------------------------------------------------------------
# The member gets the chunks they claimed for the team back, up to their own
# allowance, the same way disband does (team/disband_chunk); only chunks beyond
# it are unclaimed (user decision 2026-11-30: kicking someone no longer frees
# their base for the leader). Output: $tjk chunks kept, $tjc chunks unclaimed.
data modify storage mart:tmp td set value {}
data modify storage mart:tmp td.t set from storage mart:tmp tj.t
data modify storage mart:tmp tdm set value [{}]
data modify storage mart:tmp tdm[0].p set from storage mart:tmp tj.p
data modify storage mart:tmp lo set value {}
data modify storage mart:tmp lo.o set from storage mart:tmp tj.p
execute store result score $own mt.tmp run data get storage mart:tmp tj.p
function mart_claim:util/stats
function mart_claim:util/owner_init with storage mart:tmp lo
function mart_claim:team/leave_keep_start with storage mart:tmp lo
data modify storage mart:tmp dl set value []
function mart_claim:team/list_by with storage mart:tmp tj
execute store result score $tjl mt.tmp run data get storage mart:tmp dl
scoreboard players set $lost mt.tmp 0
execute if data storage mart:tmp dl[0] run function mart_claim:team/disband_chunk
function mart_claim:team/leave_keep_end with storage mart:tmp lo
scoreboard players operation $tjk mt.tmp = $kept mt.tmp
scoreboard players operation $tjk mt.tmp -= $kbase mt.tmp
scoreboard players operation $tjc mt.tmp = $lost mt.tmp
data remove storage mart:tmp tdm
function mart_claim:team/leave_counts with storage mart:tmp tj
function mart_claim:team/member_remove with storage mart:tmp tj
execute store result score $tjp mt.tmp run data get storage mart:tmp tj.p
function mart_claim:team/sync_id
function mart_claim:team/area_recheck with storage mart:tmp tj
execute if data storage mart_claim:data rebuild run function mart_claim:util/regions_rebuild
function mart_claim:util/bump
execute store result score $own mt.tmp run data get storage mart:tmp tj.t
function mart_claim:team/over_check
