# mart_claim:team/over_tick
# Once a second: every team in its grace period is checked again. Back within
# its pool: the period ends. Time up: the newest claims go. An hour left: online
# members are reminded once. Runs as its own command run (loop/second).

execute unless data storage mart_claim:data over[0] run return 0
data modify storage mart:tmp ol set from storage mart_claim:data over
function mart_claim:team/over_tick_step
data remove storage mart:tmp ol
