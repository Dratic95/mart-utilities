# mart_shop:util/save
# Writes mart:tmp shop back over the stored record with the same id.

data modify storage mart:tmp sv set value {}
data modify storage mart:tmp sv.id set from storage mart:tmp shop.id
function mart_shop:util/save_id with storage mart:tmp sv
