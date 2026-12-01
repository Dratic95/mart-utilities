# mart_shop:customer/unit_price
# $unit = $price after the best discount this shop gives @s for listing
# $slot. Percent discounts round up, so only "free" ever makes it 0.
# Output also: $dtype (0 none, 1 percent, 2 free), $dpct.

data modify storage mart:tmp dl set from storage mart:tmp shop.deals
scoreboard players operation $who mt.tmp = @s mt.id
scoreboard players operation $dslot mt.tmp = $slot mt.tmp
function mart_deals:discount/best
scoreboard players operation $unit mt.tmp = $price mt.tmp
execute if score $dtype mt.tmp matches 2 run scoreboard players set $unit mt.tmp 0
execute if score $dtype mt.tmp matches 1 run function mart_deals:discount/apply_pct
