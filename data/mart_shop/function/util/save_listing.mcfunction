# mart_shop:util/save_listing
# Writes mart:tmp lst back over its listing in the stored shop.

data modify storage mart:tmp sv set value {}
data modify storage mart:tmp sv.id set from storage mart:tmp shop.id
data modify storage mart:tmp sv.slot set from storage mart:tmp lst.slot
function mart_shop:util/save_listing_id with storage mart:tmp sv
