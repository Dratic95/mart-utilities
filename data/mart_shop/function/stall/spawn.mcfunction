# mart_shop:stall/spawn
# -----------------------------------------------------------------------------
# Summons the three stall entities for the loaded shop (mart:tmp shop) at the
# execution position: a clickable hitbox, a floating item and a name label.
# None of them tick any logic, so a stall costs nothing while idle.
# -----------------------------------------------------------------------------

summon interaction ~ ~ ~ {Tags:["mt.hitbox","mt.shop","mt.stall","mt.new"],width:0.9f,height:1.3f,response:1b}
# The item is turned half a turn (left_rotation) so its front, not its back,
# faces the player: the billboard turns the display towards the camera, but the
# item model's "fixed" view shows its back on that side (mt.face marks it done).
summon item_display ~ ~0.75 ~ {Tags:["mt.stall","mt.stall_item","mt.face","mt.new"],billboard:"vertical",item:{id:"minecraft:chest",count:1},transformation:{left_rotation:[0f,1f,0f,0f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.55f,0.55f,0.55f]}}
summon text_display ~ ~1.55 ~ {Tags:["mt.stall","mt.stall_label","mt.new"],billboard:"center",alignment:"center",text:'"Shop"'}

execute store result score $sid mt.tmp run data get storage mart:tmp shop.id
execute store result score $own mt.tmp run data get storage mart:tmp shop.owner
scoreboard players operation @e[type=#mart:stall_parts,tag=mt.new,distance=..3] mt.sid = $sid mt.tmp
scoreboard players operation @e[type=#mart:stall_parts,tag=mt.new,distance=..3] mt.owner = $own mt.tmp

# stall/refresh (below) writes the label text.
tag @e[type=#mart:stall_parts,tag=mt.new,distance=..3] remove mt.new
function mart_shop:stall/refresh
