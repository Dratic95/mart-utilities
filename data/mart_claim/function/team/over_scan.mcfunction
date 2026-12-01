# mart_claim:team/over_scan
# After a settings change: every live team gets team/over_check. Scheduled, so
# it runs as its own command run and can't cut mart:load short.

data modify storage mart:tmp osl set from storage mart_claim:data tids
execute if data storage mart:tmp osl[0] run function mart_claim:team/over_scan_step
data remove storage mart:tmp osl
