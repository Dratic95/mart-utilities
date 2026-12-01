# mart_tp:rtp/run
# -----------------------------------------------------------------------------
# Random teleport. Each attempt rolls a point with cheap score maths first
# (min/max ring, restricted areas) and only then lets spreadplayers load the
# terrain to find dry, solid ground within 16 blocks of it. If every attempt
# fails the player is put back where they started.
# Context: as/at the player.
# -----------------------------------------------------------------------------

ride @s dismount
function mart_tp:back/save_here

data modify storage mart:tmp rtp set value {}
data modify storage mart:tmp rtp.origin set from entity @s Pos
data modify storage mart:tmp rtp.dim set from entity @s Dimension
data modify storage mart:tmp rtp.ox set from storage mart:tmp rtp.origin[0]
data modify storage mart:tmp rtp.oy set from storage mart:tmp rtp.origin[1]
data modify storage mart:tmp rtp.oz set from storage mart:tmp rtp.origin[2]

scoreboard players operation $tries mt.tmp = #rtp.tries mt.cfg
scoreboard players set $landed mt.tmp 0
function mart_tp:rtp/attempt
execute if score $landed mt.tmp matches 0 run return run function mart_tp:rtp/fail

scoreboard players operation @s mt.rtp_cd = #now mt.tmp
scoreboard players operation @s mt.rtp_cd += #rtp.cd mt.cfg
execute at @s run function mart_tp:move/effects
function mart_claim:api/refresh
tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Whoosh! You landed at ","color":"gray"},{"nbt":"dest.bx","storage":"mart:tmp","color":"white"},{"text":", ","color":"gray"},{"nbt":"dest.bz","storage":"mart:tmp","color":"white"},{"text":".","color":"gray"}]
