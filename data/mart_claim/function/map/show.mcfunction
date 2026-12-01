# mart_claim:map/show
# -----------------------------------------------------------------------------
# 7x7 chunks around @s, north up, one clickable square per chunk. The centre is
# stored server-side (mt.cl_mx/mz/md) so a click only says which square.
# Input: $cx $cz $dc (util/select_here). Context: as the player.
# -----------------------------------------------------------------------------

scoreboard players operation @s mt.cl_mx = $cx mt.tmp
scoreboard players operation @s mt.cl_mz = $cz mt.tmp
scoreboard players operation @s mt.cl_md = $dc mt.tmp
scoreboard players operation $cme mt.tmp = @s mt.id
execute unless function mart_claim:lookup/setup run return run tellraw @s ["",{"text":"  No land can be claimed in this dimension.","color":"dark_gray"}]
scoreboard players set $mr mt.tmp 0
function mart_claim:map/row
tellraw @s ["",{"text":"  ■","color":"green"},{"text":" yours  ","color":"gray"},{"text":"■","color":"aqua"},{"text":" trusted  ","color":"gray"},{"text":"■","color":"gold"},{"text":" server  ","color":"gray"},{"text":"■","color":"red"},{"text":" others  ","color":"gray"},{"text":"■","color":"dark_gray"},{"text":" wild  ","color":"gray"},{"text":"■","color":"white"},{"text":" you  (north is up)","color":"gray"}]
