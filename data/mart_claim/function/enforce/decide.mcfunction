# mart_claim:enforce/decide
# -----------------------------------------------------------------------------
# Turns @s's rights where they stand into what they may reach right now, and
# applies only what changed:
#   $rb block reach in blocks (5 = normal), $rk mining (1 = normal, 0 = none),
#   $re entity reach in blocks (3 = normal)
# Context: as/at the player. Fence input: $bx $bz $lx $lz (enforce/locate) when
# $loc is 1; with $loc 0 the cached fence is used.
# -----------------------------------------------------------------------------

#> Rights here: base rights, plus pass rights inside an area of the same owner
scoreboard players operation $perm mt.tmp = @s mt.cl_p
scoreboard players set $passlb mt.tmp 0
scoreboard players set $passle mt.tmp 0
execute if entity @s[tag=mt.cl_inpass] if score @s mt.cl_po = @s mt.cl_o run function mart_claim:enforce/add_pass
scoreboard players operation $pe mt.tmp = $perm mt.tmp
scoreboard players operation $pe mt.tmp %= #2 mt.const

scoreboard players set $rb mt.tmp 5
scoreboard players set $rk mt.tmp 1
scoreboard players set $re mt.tmp 3
# Below Build nothing can be mined; below Use nothing can be reached.
execute if score $perm mt.tmp matches ..3 run scoreboard players set $rk mt.tmp 0
execute if score $perm mt.tmp matches ..1 run scoreboard players set $rb mt.tmp 0
execute if score $perm mt.tmp matches 2..3 run function mart_claim:enforce/hands
execute if score $pe mt.tmp matches 0 run scoreboard players set $re mt.tmp 0

# The owner's own shop stalls and pass kiosks stay clickable for visitors.
# Review fix (loop 1): any stall used to count, so a stall placed in the
# wilderness next to a claim lifted entity protection inside it, and it also
# switched off the entity fence. Now only hitboxes of this land's owner count
# (stalls and kiosks carry mt.owner) and the fence always applies.
scoreboard players operation $co mt.tmp = @s mt.cl_o
# Kiosks nearby get their owner from their area every time (loop 3/4): old
# kiosks had none, and a kiosk whose area was deleted while it was unloaded
# must stop counting (backfill_m gives those -2).
execute if score $re mt.tmp matches 0 as @e[type=interaction,tag=mt.kiosk,distance=..5] run function mart_area:kiosk/backfill_owner
# Not next to another owner's land where entities are off (mt.cl_mixed): the
# exception would reach across that border (review fix, loop 2).
execute if score $re mt.tmp matches 0 unless entity @s[tag=mt.cl_mixed] as @e[type=interaction,tag=mt.hitbox,distance=..5] if score @s mt.owner = $co mt.tmp run scoreboard players set $re mt.tmp 3
# Team land: stalls and kiosks of any member count.
execute if score $re mt.tmp matches 0 if score $co mt.tmp matches 1000001.. unless entity @s[tag=mt.cl_mixed] as @e[type=interaction,tag=mt.hitbox,distance=..5] run function mart_claim:enforce/stall_team
# Pass rights only reach as far as the area edge (review fix, loop 1).
execute if score $passlb mt.tmp matches 1 run scoreboard players operation $rb mt.tmp < @s mt.cl_pd
# Entities one block shorter: hitboxes outside the area stick into it.
scoreboard players operation $pde mt.tmp = @s mt.cl_pd
scoreboard players remove $pde mt.tmp 1
execute if score $pde mt.tmp matches ..-1 run scoreboard players set $pde mt.tmp 0
execute if score $passle mt.tmp matches 1 run scoreboard players operation $re mt.tmp < $pde mt.tmp

# Fence: worked out again only after a fresh position read ($loc 1); a player
# who stayed in their block keeps the cached result.
execute if entity @s[tag=mt.cl_fence] if score $loc mt.tmp matches 1 run function mart_claim:enforce/fence
execute if entity @s[tag=mt.cl_fence] if score $loc mt.tmp matches 0 run function mart_claim:enforce/fence_use
function mart_claim:enforce/apply
