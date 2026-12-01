# One team of mart:tmp osl for team/over_scan.
execute store result score $own mt.tmp run data get storage mart:tmp osl[0].id
function mart_claim:team/over_check
data remove storage mart:tmp osl[0]
execute if data storage mart:tmp osl[0] run function mart_claim:team/over_scan_step
