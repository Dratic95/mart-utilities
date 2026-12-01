# mart_claim:team/area_recheck
# -----------------------------------------------------------------------------
# Macro args: p. After p left a team (or it was disbanded), checks p's active
# areas: one that now covers land of someone else (their old team, or a former
# teammate) locks those owners out of it, so online moderators are told.
# (Review fix, teams loop 1.)
# -----------------------------------------------------------------------------
execute unless score #on.area mt.cfg matches 1 run return 0
data modify storage mart:tmp arc set value []
$data modify storage mart:tmp arc append from storage mart_area:data areas[{owner:$(p),status:1}]
execute if data storage mart:tmp arc[0] run function mart_claim:team/area_recheck_step
