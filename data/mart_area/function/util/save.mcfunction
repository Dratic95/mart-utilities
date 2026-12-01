# Writes mart:tmp ar back over its stored record.
data modify storage mart:tmp aa set value {}
data modify storage mart:tmp aa.id set from storage mart:tmp ar.id
function mart_area:util/save_id with storage mart:tmp aa
