# Walks mart:tmp nn (index entries) for near/now.
function mart_area:near/now_check with storage mart:tmp nn[0]
data remove storage mart:tmp nn[0]
execute if data storage mart:tmp nn[0] run function mart_area:near/now_step
