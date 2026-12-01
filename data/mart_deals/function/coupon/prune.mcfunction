# mart_deals:coupon/prune
# Drops expired coupons from the registry (runs when a coupon is created).

# The kept coupons go to mart:tmp pk and replace the list only at the end, so a
# cut-short run can never lose coupons (stress fix: it used to empty the live
# list first).
data modify storage mart:tmp pr set from storage mart_deals:data coupons
data modify storage mart:tmp pk set value []
execute if data storage mart:tmp pr[0] run function mart_deals:coupon/prune_step
execute unless data storage mart:tmp pr[0] run data modify storage mart_deals:data coupons set from storage mart:tmp pk
data remove storage mart:tmp pr
data remove storage mart:tmp pk
