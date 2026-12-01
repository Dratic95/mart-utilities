# mart_tp:warp/set
# -----------------------------------------------------------------------------
# ADMIN (needs op): /function mart_tp:warp/set {name:"spawn"}
# Creates the warp at your position, or moves it if the name already exists
# (the warp keeps its id). Names are 1-24 characters and are only ever shown
# through NBT text components, so they can't inject anything into chat.
# Context: as the op player (not the console - a position is needed).
# -----------------------------------------------------------------------------

execute unless entity @s[type=player] run return fail
$data modify storage mart:tmp w set value {name:"$(name)"}
execute store result score $len mt.tmp run data get storage mart:tmp w.name
execute unless score $len mt.tmp matches 1..24 run return run tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Warp names must be 1 to 24 characters long.","color":"red"}]

data modify storage mart:tmp pos set from entity @s Pos
data modify storage mart:tmp rot set from entity @s Rotation
data modify storage mart:tmp w.dim set from entity @s Dimension
data modify storage mart:tmp w.x set from storage mart:tmp pos[0]
data modify storage mart:tmp w.y set from storage mart:tmp pos[1]
data modify storage mart:tmp w.z set from storage mart:tmp pos[2]
data modify storage mart:tmp w.yaw set from storage mart:tmp rot[0]
data modify storage mart:tmp w.pitch set from storage mart:tmp rot[1]
execute store result storage mart:tmp w.bx int 1 run data get storage mart:tmp pos[0]
execute store result storage mart:tmp w.bz int 1 run data get storage mart:tmp pos[2]
function mart_tp:util/dim_name
data modify storage mart:tmp w.dn set from storage mart:tmp dn

# Keep the id of an existing warp with the same name, otherwise take a new one.
scoreboard players set $wid mt.tmp 0
$execute store result score $wid mt.tmp run data get storage mart_tp:data warps[{name:"$(name)"}].id
execute if score $wid mt.tmp matches 0 store result score $wid mt.tmp run data get storage mart_tp:data next_warp
execute store result storage mart:tmp w.id int 1 run scoreboard players get $wid mt.tmp
scoreboard players add $wid mt.tmp 1
execute store result score $next mt.tmp run data get storage mart_tp:data next_warp
execute if score $wid mt.tmp > $next mt.tmp store result storage mart_tp:data next_warp int 1 run scoreboard players get $wid mt.tmp

$data remove storage mart_tp:data warps[{name:"$(name)"}]
data modify storage mart_tp:data warps append from storage mart:tmp w
tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Warp ","color":"gray"},{"nbt":"w.name","storage":"mart:tmp","color":"white"},{"text":" saved as #","color":"gray"},{"nbt":"w.id","storage":"mart:tmp","color":"white"},{"text":".","color":"gray"}]
