# mart_area:near/second
# -----------------------------------------------------------------------------
# Once a second: find which areas have a player within near_margin of them.
# Those players get mt.near and those areas go on the "hot" list; only hot
# areas x near players are checked every tick. Players are always loaded, so
# this works for areas of any size, even in unloaded chunks.
# -----------------------------------------------------------------------------

tag @a[tag=mt.near] remove mt.near
scoreboard players reset @a mt.ok_area
scoreboard players reset @a mt.no_area
data modify storage mart_area:data hot set value []
# Only the regions players stand in (index/bucket_add): each player's region is
# looked up once, and each region's areas are checked once (stress fix).
data modify storage mart:tmp nv set value []
execute if data storage mart_area:data index[0] as @a at @s run function mart_area:near/player
data remove storage mart:tmp nv
data remove storage mart:tmp nl
execute store result score #hot mt.tmp run data get storage mart_area:data hot

# Players far from every area: forget their safe spot, pass timer and give
# reach back.
scoreboard players reset @a[tag=!mt.near] mt.sx
scoreboard players reset @a[tag=!mt.near] mt.pu
execute as @a[tag=mt.locked,tag=!mt.near] run function mart_area:lock/release

# Moderator outlines and pass expiry warnings
execute as @a[scores={mt.preview=1..}] at @s run function mart_area:mod/preview_tick
execute as @a[tag=mt.near,scores={mt.pu=1..}] run function mart_area:pass/warn_check
