# mart_area:pass/buy
# -----------------------------------------------------------------------------
# Buys (or extends) a pass for @s's current area. Input: $aid = period
# (1 = hour, 2 = day, 3 = week). Same order as shops: checks -> discount ->
# coupon -> payment (all or nothing) -> coupon used -> pass written.
# -----------------------------------------------------------------------------

scoreboard players operation $period mt.tmp = $aid mt.tmp
execute unless score $period mt.tmp matches 1..3 run return run function mart:util/stale
scoreboard players operation $aid mt.tmp = @s mt.ctx_area
execute unless score $aid mt.tmp matches 1.. run return run function mart:util/stale
scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_area:util/load
execute if score $ok mt.tmp matches 0 run return run function mart:util/stale
execute unless data storage mart:tmp ar{status:1} run return run function mart:util/stale
execute if function mart_area:util/is_owner run return run tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"You own this area, so you never need a pass.","color":"gray"}]

execute if score $period mt.tmp matches 1 store result score $price mt.tmp run data get storage mart:tmp ar.prices.h
execute if score $period mt.tmp matches 2 store result score $price mt.tmp run data get storage mart:tmp ar.prices.d
execute if score $period mt.tmp matches 3 store result score $price mt.tmp run data get storage mart:tmp ar.prices.w
execute if score $price mt.tmp matches ..0 run return run tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"That pass isn't for sale.","color":"red"}]

data modify storage mart:tmp dl set from storage mart:tmp ar.deals
scoreboard players operation $who mt.tmp = @s mt.id
scoreboard players set $dslot mt.tmp 0
function mart_deals:discount/best
execute if score $dtype mt.tmp matches 2 run return run tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"You already have free access here.","color":"green"}]
scoreboard players operation $unit mt.tmp = $price mt.tmp
execute if score $dtype mt.tmp matches 1 run function mart_deals:discount/apply_pct
# Never more than the price shown in the pass view (stress fix: the owner could
# raise it between the view and the click). An unset score means not shown.
execute if score $period mt.tmp matches 1 unless score $unit mt.tmp <= @s mt.ctx_pp1 run return run function mart_area:pass/price_changed
execute if score $period mt.tmp matches 2 unless score $unit mt.tmp <= @s mt.ctx_pp2 run return run function mart_area:pass/price_changed
execute if score $period mt.tmp matches 3 unless score $unit mt.tmp <= @s mt.ctx_pp3 run return run function mart_area:pass/price_changed
# New end time, worked out before any money moves: at most 365 days ahead, so
# stacking passes can't overflow the score (stress fix).
data modify storage mart:tmp args set value {}
execute store result storage mart:tmp args.p int 1 run scoreboard players get @s mt.id
data modify storage mart:tmp me set from storage mart:tmp ar
scoreboard players set $u mt.tmp 0
function mart_area:menu_pass_until with storage mart:tmp args
execute if score $u mt.tmp < #now mt.tmp run scoreboard players operation $u mt.tmp = #now mt.tmp
scoreboard players operation $left mt.tmp = $u mt.tmp
scoreboard players operation $left mt.tmp -= #now mt.tmp
execute if score $period mt.tmp matches 1 run scoreboard players add $left mt.tmp 72000
execute if score $period mt.tmp matches 2 run scoreboard players add $left mt.tmp 1728000
execute if score $period mt.tmp matches 3 run scoreboard players add $left mt.tmp 12096000
execute if score $left mt.tmp matches 630720001.. run return run tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"Your pass already runs for most of a year. Buy more once it's shorter.","color":"red"}]

execute store result score $own mt.tmp run data get storage mart:tmp ar.owner
scoreboard players set $ckind mt.tmp 2
scoreboard players operation $cowner mt.tmp = $own mt.tmp
scoreboard players operation $ctarget mt.tmp = $aid mt.tmp
function mart_deals:coupon/check
execute if score $cbad mt.tmp matches 1.. run return run function mart_deals:coupon/bad_msg
scoreboard players operation $pay mt.tmp = $unit mt.tmp
scoreboard players operation $pay mt.tmp -= $cval mt.tmp
execute if score $pay mt.tmp matches ..-1 run scoreboard players set $pay mt.tmp 0

scoreboard players operation $me mt.tmp = @s mt.id
scoreboard players operation $from mt.tmp = $me mt.tmp
scoreboard players operation $to mt.tmp = $own mt.tmp
scoreboard players operation $amt mt.tmp = $pay mt.tmp
scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_bank:api/transfer
execute if score $ok mt.tmp matches 0 if score $why mt.tmp matches 1 run return run tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"You don't have enough Mart Bucks. This pass costs ","color":"red"},{"score":{"name":"$pay","objective":"mt.tmp"},"color":"white"},{"text":" MB.","color":"red"}]
execute if score $ok mt.tmp matches 0 run return run tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"The owner can't receive any more Mart Bucks right now (balance limit).","color":"red"}]
execute if score $cserial mt.tmp matches 1.. run function mart_deals:coupon/consume

# New end time: from now, or from the end of a pass that is still running.
scoreboard players operation $u mt.tmp = #now mt.tmp
scoreboard players operation $u mt.tmp += $left mt.tmp
function mart_area:pass/write

# History, owner notice, confirmation
scoreboard players operation $pid mt.tmp = $me mt.tmp
scoreboard players set $kind mt.tmp 6
scoreboard players operation $amt mt.tmp = $pay mt.tmp
scoreboard players operation $other mt.tmp = $aid mt.tmp
function mart_bank:api/log
scoreboard players operation $pid mt.tmp = $own mt.tmp
scoreboard players set $kind mt.tmp 7
function mart_bank:api/log
scoreboard players set $online mt.tmp 0
execute as @a if score @s mt.id = $own mt.tmp run scoreboard players set $online mt.tmp 1
tag @s add mt.buyer
execute as @a if score @s mt.id = $own mt.tmp run tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"selector":"@a[tag=mt.buyer,limit=1]","color":"white"},{"text":" bought a pass for your area #","color":"gray"},{"score":{"name":"$aid","objective":"mt.tmp"},"color":"white"},{"text":" (","color":"gray"},{"score":{"name":"$pay","objective":"mt.tmp"},"color":"yellow"},{"text":" MB).","color":"gray"}]
tag @s remove mt.buyer
scoreboard players operation $pid mt.tmp = $own mt.tmp
execute if score $online mt.tmp matches 0 if score $pay mt.tmp matches 1.. run function mart_bank:api/offline_income

# Takes effect straight away.
scoreboard players reset @s mt.no_area
function mart_deals:discount/time_left
tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"Pass bought for ","color":"gray"},{"score":{"name":"$pay","objective":"mt.tmp"},"color":"yellow"},{"text":" MB. Access: ","color":"gray"},{"nbt":"dr.when","storage":"mart:tmp","color":"green"},{"text":".","color":"gray"}]
execute if score $cserial mt.tmp matches 1.. run tellraw @s ["",{"text":"  Your coupon took ","color":"gray"},{"score":{"name":"$cval","objective":"mt.tmp"},"color":"green"},{"text":" MB off.","color":"gray"}]
playsound minecraft:entity.villager.yes player @s ~ ~ ~ 0.6 1.2
