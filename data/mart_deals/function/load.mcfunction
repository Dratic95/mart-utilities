# mart_deals:load
# Coupons (registry of serials) and per-player discounts, shared by shops
# (kind 1) and area passes (kind 2). Idempotent.

#> Wizard state while an owner sets up a coupon or discount
scoreboard objectives add mt.w_kind dummy
scoreboard objectives add mt.w_id dummy
scoreboard objectives add mt.w_p dummy
scoreboard objectives add mt.w_scope dummy
scoreboard objectives add mt.w_v dummy

execute unless data storage mart_deals:data coupons run data modify storage mart_deals:data coupons set value []
execute unless data storage mart_deals:data next_serial run data modify storage mart_deals:data next_serial set value 1001
