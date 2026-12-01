# mart_deals:coupon/check
# -----------------------------------------------------------------------------
# Reads a coupon from @s's off-hand, if there is one, and validates it.
# Input: $ckind (1 shop / 2 area), $cowner, $ctarget (shop or area id).
# Output: $cserial (0 = no coupon held), $cval (MB off), $cbad (0 = fine,
# 1 = used/unknown, 2 = wrong kind, 3 = not valid here, 4 = expired).
# -----------------------------------------------------------------------------

scoreboard players set $cserial mt.tmp 0
scoreboard players set $cval mt.tmp 0
scoreboard players set $cbad mt.tmp 0
data remove storage mart:tmp oh
data modify storage mart:tmp oh set from entity @s Inventory[{Slot:-106b}]
execute unless data storage mart:tmp oh.components."minecraft:custom_data".mt_coupon run return 0

execute store result score $cserial mt.tmp run data get storage mart:tmp oh.components."minecraft:custom_data".mt_coupon.serial
data remove storage mart:tmp cp
data modify storage mart:tmp cq set value {}
execute store result storage mart:tmp cq.serial int 1 run scoreboard players get $cserial mt.tmp
function mart_deals:coupon/lookup with storage mart:tmp cq
execute unless data storage mart:tmp cp.serial run return run scoreboard players set $cbad mt.tmp 1

execute store result score $x mt.tmp run data get storage mart:tmp cp.kind
execute unless score $x mt.tmp = $ckind mt.tmp run return run scoreboard players set $cbad mt.tmp 2
execute store result score $x mt.tmp run data get storage mart:tmp cp.owner
execute unless score $x mt.tmp = $cowner mt.tmp run return run scoreboard players set $cbad mt.tmp 3
execute store result score $x mt.tmp run data get storage mart:tmp cp.scope
execute unless score $x mt.tmp matches 0 unless score $x mt.tmp = $ctarget mt.tmp run return run scoreboard players set $cbad mt.tmp 3
execute store result score $x mt.tmp run data get storage mart:tmp cp.until
execute unless score $x mt.tmp matches 0 if score $x mt.tmp <= #now mt.tmp run return run scoreboard players set $cbad mt.tmp 4
execute store result score $cval mt.tmp run data get storage mart:tmp cp.value
