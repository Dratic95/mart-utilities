# Deletes area $aid everywhere: record, index, hot list and loaded kiosk.
data modify storage mart:tmp aa set value {}
execute store result storage mart:tmp aa.id int 1 run scoreboard players get $aid mt.tmp
function mart_area:util/delete_record_m with storage mart:tmp aa
function mart_area:index/remove
function mart_area:kiosk/remove
