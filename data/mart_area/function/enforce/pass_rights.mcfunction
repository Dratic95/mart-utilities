# mart_area:enforce/pass_rights
# @s may be in area id (owner, pass or free deal). Inside the area itself,
# land claims add the area's pass rights for this tick (see
# mart_claim:enforce/decide). Macro args: the hot index entry.

# (".0": positioned would otherwise move whole numbers to the block centre.)
$execute in $(dim) positioned $(x1).0 -2048 $(z1).0 unless entity @s[dx=$(w),dy=4096,dz=$(d)] run return 0
# The owner has every right anyway.
$execute if score @s mt.id matches $(o) run return 0
tag @s add mt.cl_inpass
$scoreboard players set @s mt.cl_po $(o)
# An area owner in a team: their pass rights count on the team's land, but
# only when they are an officer or the leader. A plain member can't hand out
# rights on land they can't set rules for (review fix, teams loop 1).
$execute if data storage mart_claim:data pt."$(o)" run function mart_area:enforce/pass_team {o:$(o)}
$scoreboard players set @s mt.cl_pp $(pp)
# Review fix (loop 1): pass rights reached about 4.5 blocks past the area
# edge onto the owner's other land. mt.cl_pd = whole blocks from @s's block
# to the nearest edge, and claims cap reach at that.
execute summon minecraft:marker run function mart_claim:pos/read
# ("scoreboard players remove" refuses negative numbers, so corners are set
# into a score first.)
scoreboard players operation $pd mt.tmp = $bx mt.tmp
$scoreboard players set $pq mt.tmp $(x1)
scoreboard players operation $pd mt.tmp -= $pq mt.tmp
$scoreboard players set $pq mt.tmp $(x2)
scoreboard players operation $pq mt.tmp -= $bx mt.tmp
scoreboard players operation $pd mt.tmp < $pq mt.tmp
scoreboard players operation $pq mt.tmp = $bz mt.tmp
$scoreboard players set $pz1 mt.tmp $(z1)
scoreboard players operation $pq mt.tmp -= $pz1 mt.tmp
scoreboard players operation $pd mt.tmp < $pq mt.tmp
$scoreboard players set $pq mt.tmp $(z2)
scoreboard players operation $pq mt.tmp -= $bz mt.tmp
scoreboard players operation $pd mt.tmp < $pq mt.tmp
# A hitbox can overlap the area while the centre is just outside it, which
# gave -1 here and removed every limit (review fix, claims loop 2).
execute if score $pd mt.tmp matches ..-1 run scoreboard players set $pd mt.tmp 0
scoreboard players operation @s mt.cl_pd = $pd mt.tmp
return 0
