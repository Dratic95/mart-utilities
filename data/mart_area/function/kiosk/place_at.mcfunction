# Context: as the owner, positioned at the kiosk block centre.

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:stall/check_spot
execute if score $ok mt.tmp matches 0 run return 0

# Same dimension as the area, and outside its no-interact strip.
data modify storage mart:tmp qd set from storage mart:tmp ar.dim
execute store success score $diff mt.tmp run data modify storage mart:tmp qd set from storage mart:tmp dest.dim
execute if score $diff mt.tmp matches 1 run return run tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"Place the kiosk in the same dimension as the area.","color":"red"}]
execute store result score $b mt.tmp run data get storage mart:tmp ar.x1
scoreboard players operation $b mt.tmp -= #area.lock mt.cfg
scoreboard players set $inside mt.tmp 1
execute if score $px mt.tmp < $b mt.tmp run scoreboard players set $inside mt.tmp 0
execute store result score $b mt.tmp run data get storage mart:tmp ar.x2
scoreboard players operation $b mt.tmp += #area.lock mt.cfg
execute if score $px mt.tmp > $b mt.tmp run scoreboard players set $inside mt.tmp 0
execute store result score $b mt.tmp run data get storage mart:tmp ar.z1
scoreboard players operation $b mt.tmp -= #area.lock mt.cfg
execute if score $pz mt.tmp < $b mt.tmp run scoreboard players set $inside mt.tmp 0
execute store result score $b mt.tmp run data get storage mart:tmp ar.z2
scoreboard players operation $b mt.tmp += #area.lock mt.cfg
execute if score $pz mt.tmp > $b mt.tmp run scoreboard players set $inside mt.tmp 0
execute if score $inside mt.tmp matches 1 run return run tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"Place the kiosk outside the area and its ","color":"red"},{"score":{"name":"#area.lock","objective":"mt.cfg"},"color":"white"},{"text":"-block no-interact strip, so buyers can reach it.","color":"red"}]

function mart_area:kiosk/remove
summon interaction ~ ~ ~ {Tags:["mt.hitbox","mt.kiosk","mt.kiosk_part","mt.new"],width:0.9f,height:1.3f,response:1b}
summon text_display ~ ~1.4 ~ {Tags:["mt.kiosk_part","mt.new"],billboard:"center",alignment:"center",text:'"Kiosk"'}
scoreboard players operation @e[type=#mart:stall_parts,tag=mt.new,distance=..3] mt.aid = $aid mt.tmp
# The area owner, so land claims can tell their kiosk from someone else's.
execute store result score @e[type=#mart:stall_parts,tag=mt.new,distance=..3] mt.owner run data get storage mart:tmp ar.owner
data modify storage mart:tmp lb set value {}
data modify storage mart:tmp lb.id set from storage mart:tmp ar.id
execute as @e[type=text_display,tag=mt.new,distance=..3,limit=1] run function mart_area:kiosk/label with storage mart:tmp lb
tag @e[type=#mart:stall_parts,tag=mt.new,distance=..3] remove mt.new
data modify storage mart:tmp ar.kiosk set value 1b
function mart_area:util/save
tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"Pass kiosk placed. Anyone can right-click it to buy a pass.","color":"gray"}]
