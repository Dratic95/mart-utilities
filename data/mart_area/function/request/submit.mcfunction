# mart_area:request/submit
# -----------------------------------------------------------------------------
# Turns @s's two corners into a pending area for moderators to review.
# Rejected here already: missing corners, different dimensions, too big,
# over the per-player limit, overlapping any existing or pending area.
# -----------------------------------------------------------------------------

function mart_area:request/load_draft
execute if score $rok mt.tmp matches 1 run return run tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"Set both corners first with /trigger areapos set 1 and set 2.","color":"red"}]
execute if score $rok mt.tmp matches 2 run return run tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"Both corners must be in the same dimension.","color":"red"}]
execute if score $rw mt.tmp > #area.size mt.cfg run return run function mart_area:request/too_big
execute if score $rd mt.tmp > #area.size mt.cfg run return run function mart_area:request/too_big

# Per-player limit (pending + active)
data modify storage mart:tmp cnt set from storage mart_area:data areas
data modify storage mart:tmp args set value {}
execute store result storage mart:tmp args.p int 1 run scoreboard players get @s mt.id
scoreboard players set $count mt.tmp 0
execute store result score $count mt.tmp run function mart_area:request/count_owned with storage mart:tmp args
data remove storage mart:tmp cnt
execute if score $count mt.tmp >= #area.max mt.cfg run return run tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"You already have the maximum of ","color":"red"},{"score":{"name":"#area.max","objective":"mt.cfg"},"color":"white"},{"text":" area(s), counting pending requests.","color":"red"}]

# No overlap with any area, pending or active
scoreboard players set $ohit mt.tmp 0
data modify storage mart:tmp ov set from storage mart_area:data areas
execute if data storage mart:tmp ov[0] run function mart_area:request/overlap_step
data remove storage mart:tmp ov
execute if score $ohit mt.tmp matches 1.. run return run tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"That overlaps area #","color":"red"},{"score":{"name":"$ohit","objective":"mt.tmp"},"color":"white"},{"text":". Choose another spot.","color":"red"}]

# Not over land another player has claimed (the no-interact strip included)
scoreboard players operation $ax1 mt.tmp = $rx1 mt.tmp
scoreboard players operation $az1 mt.tmp = $rz1 mt.tmp
scoreboard players operation $ax2 mt.tmp = $rx2 mt.tmp
scoreboard players operation $az2 mt.tmp = $rz2 mt.tmp
scoreboard players operation $aown mt.tmp = @s mt.id
data modify storage mart:tmp kd set from storage mart:tmp drf.c1.dim
scoreboard players set $khit mt.tmp 0
execute if score #on.claim mt.cfg matches 1 store result score $khit mt.tmp run function mart_claim:api/area_conflict
execute if score $khit mt.tmp matches 1 run return run tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"That area, or its no-interact strip, would cover land another player has claimed.","color":"red"}]

# Create the pending record
execute store result score $aid mt.tmp run data get storage mart_area:data next_id
scoreboard players operation $next mt.tmp = $aid mt.tmp
scoreboard players add $next mt.tmp 1
execute store result storage mart_area:data next_id int 1 run scoreboard players get $next mt.tmp
data modify storage mart:tmp ar set value {status:0,kiosk:0b,next_deal:1,prices:{h:0,d:0,w:0},passes:[],deals:[],dn:"Other dimension"}
execute store result storage mart:tmp ar.id int 1 run scoreboard players get $aid mt.tmp
execute store result storage mart:tmp ar.owner int 1 run scoreboard players get @s mt.id
data modify storage mart:tmp ar.dim set from storage mart:tmp drf.c1.dim
execute if data storage mart:tmp ar{dim:"minecraft:overworld"} run data modify storage mart:tmp ar.dn set value "Overworld"
execute if data storage mart:tmp ar{dim:"minecraft:the_nether"} run data modify storage mart:tmp ar.dn set value "Nether"
execute if data storage mart:tmp ar{dim:"minecraft:the_end"} run data modify storage mart:tmp ar.dn set value "End"
execute store result storage mart:tmp ar.x1 int 1 run scoreboard players get $rx1 mt.tmp
execute store result storage mart:tmp ar.z1 int 1 run scoreboard players get $rz1 mt.tmp
execute store result storage mart:tmp ar.x2 int 1 run scoreboard players get $rx2 mt.tmp
execute store result storage mart:tmp ar.z2 int 1 run scoreboard players get $rz2 mt.tmp
data modify storage mart_area:data areas append from storage mart:tmp ar
function mart_area:request/clear_draft with storage mart:tmp args

tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"Request #","color":"gray"},{"score":{"name":"$aid","objective":"mt.tmp"},"color":"white"},{"text":" sent. A moderator will check it, and you'll be told the result.","color":"gray"}]
tellraw @a[tag=mt.mod] ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"selector":"@s","color":"white"},{"text":" requested a new area (#","color":"gray"},{"score":{"name":"$aid","objective":"mt.tmp"},"color":"white"},{"text":"). ","color":"gray"},{"text":"[Review queue]","color":"gold","clickEvent":{"action":"run_command","value":"/trigger mt.click set 50000000"}}]
