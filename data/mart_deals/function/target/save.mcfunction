# mart_deals:target/save
# Writes mart:tmp tg.deals / tg.next_deal back to the shop or area.

data modify storage mart:tmp ta set value {}
data modify storage mart:tmp ta.id set from storage mart:tmp tg.id
execute if score @s mt.w_kind matches 1 run function mart_deals:target/save_shop with storage mart:tmp ta
execute if score @s mt.w_kind matches 2 run function mart_deals:target/save_area with storage mart:tmp ta
