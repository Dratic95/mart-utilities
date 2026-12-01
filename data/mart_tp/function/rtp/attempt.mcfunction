# mart_tp:rtp/attempt
# One landing attempt; recurses while attempts remain. Sets $landed to 1 on
# success and leaves the landing column in mart:tmp dest.{bx,bz}.

execute if score $tries mt.tmp matches ..0 run return 0
scoreboard players remove $tries mt.tmp 1

scoreboard players set $rolls mt.tmp 20
scoreboard players set $rolled mt.tmp 0
function mart_tp:rtp/roll with storage mart:config settings.tp
execute if score $rolled mt.tmp matches 0 run return run function mart_tp:rtp/attempt

execute store result storage mart:tmp rtp.x int 1 run scoreboard players get $rx mt.tmp
execute store result storage mart:tmp rtp.z int 1 run scoreboard players get $rz mt.tmp
scoreboard players set $ok mt.tmp 0
function mart_tp:rtp/spread with storage mart:tmp rtp
execute if score $ok mt.tmp matches 0 run return run function mart_tp:rtp/attempt

# spreadplayers may shift the player up to 16 blocks: check the real spot too.
data modify storage mart:tmp rtp.pos set from entity @s Pos
data modify storage mart:tmp dest set value {}
data modify storage mart:tmp dest.dim set from storage mart:tmp rtp.dim
execute store result storage mart:tmp dest.bx int 1 run data get storage mart:tmp rtp.pos[0]
execute store result storage mart:tmp dest.bz int 1 run data get storage mart:tmp rtp.pos[2]
scoreboard players set $blocked mt.tmp 0
execute if score #on.area mt.cfg matches 1 store result score $blocked mt.tmp run function mart_area:api/blocked_dest
execute if score $blocked mt.tmp matches 1 run return run function mart_tp:rtp/attempt
# Never into someone else's claimed land either.
execute if score #on.claim mt.cfg matches 1 if function mart_claim:api/foreign_dest run return run function mart_tp:rtp/attempt

scoreboard players set $landed mt.tmp 1
