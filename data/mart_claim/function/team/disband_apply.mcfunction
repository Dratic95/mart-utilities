# mart_claim:team/disband_apply
# -----------------------------------------------------------------------------
# Ends team $dteam. Each member gets back the chunks they claimed as their own
# land, up to their own allowance (min(free + bought, max)); anything over is
# unclaimed. The team's trust list and record are removed. Members are told
# now, or on their next join.
# -----------------------------------------------------------------------------

scoreboard players operation $dme mt.tmp = @s mt.id
data modify storage mart:tmp td set value {}
execute store result storage mart:tmp td.t int 1 run scoreboard players get $dteam mt.tmp
function mart_claim:team/disband_members with storage mart:tmp td
data modify storage mart:tmp tda set from storage mart:tmp tdm
execute if data storage mart:tmp tdm[0] run function mart_claim:team/disband_step
# The team's trust entries (reverse index too), then its records
data modify storage mart:tmp tl set value []
data modify storage mart:tmp tr set value {}
data modify storage mart:tmp tr.f set from storage mart:tmp td.t
function mart_claim:admin/wipe_trust_list with storage mart:tmp tr
execute if data storage mart:tmp tl[0] run function mart_claim:admin/wipe_trust_step
function mart_claim:team/disband_records with storage mart:tmp td
execute if data storage mart:tmp tda[0] run function mart_claim:team/disband_areas
execute if data storage mart_claim:data rebuild run function mart_claim:util/regions_rebuild
function mart_claim:util/bump
