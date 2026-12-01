# Former members of a disbanded team (mart:tmp tda): check their areas.
function mart_claim:team/area_recheck with storage mart:tmp tda[0]
data remove storage mart:tmp tda[0]
execute if data storage mart:tmp tda[0] run function mart_claim:team/disband_areas
