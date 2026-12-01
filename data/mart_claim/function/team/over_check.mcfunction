# mart_claim:team/over_check
# -----------------------------------------------------------------------------
# Starts or ends team $own's over-limit grace period. Called after anything that
# can change a team's land or pool: join, leave, kick, admin wipe and grant,
# and settings changes (team/over_scan). Input: $own (team id).
# Over: the team keeps its land and has #cl.grace ticks (team_grace_hours of
# server running time) to get back under; then its newest claims go
# (team/over_trim). Uses $al, $n (util/stats) and mart:tmp oc.
# -----------------------------------------------------------------------------

execute unless score $own mt.tmp matches 1000001.. run return 0
data modify storage mart:tmp oc set value {}
execute store result storage mart:tmp oc.t int 1 run scoreboard players get $own mt.tmp
function mart_claim:team/over_exists with storage mart:tmp oc
execute if score $oex mt.tmp matches 0 run return run function mart_claim:team/over_clear with storage mart:tmp oc
function mart_claim:util/stats
execute if score $n mt.tmp > $al mt.tmp run return run function mart_claim:team/over_start with storage mart:tmp oc
function mart_claim:team/over_clear with storage mart:tmp oc
