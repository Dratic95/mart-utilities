# mart_area:enforce/in_zone
# -----------------------------------------------------------------------------
# @s is inside the lock box of area id. With access: nothing happens. Without
# access: no interaction this tick, and if @s is inside the area itself they
# are sent back out. Access is cached per second, so the storage lookup runs
# at most once a second per player and area.
# Macro args: the hot index entry. Context: as/at the player.
# -----------------------------------------------------------------------------

# With access, land claims may give pass rights inside the area (pass_rights).
$execute if score @s mt.ok_area matches $(id) run return run function mart_area:enforce/pass_rights with storage mart:tmp hl[0]
$execute unless score @s mt.no_area matches $(id) run function mart_area:access/cache {id:$(id)}
$execute if score @s mt.ok_area matches $(id) run return run function mart_area:enforce/pass_rights with storage mart:tmp hl[0]

tag @s add mt.lock_now
# (".0": positioned would otherwise move whole numbers to the block centre.)
$execute in $(dim) positioned $(x1).0 -2048 $(z1).0 if entity @s[dx=$(w),dy=4096,dz=$(d)] run function mart_area:enforce/eject with storage mart:tmp hl[0]
