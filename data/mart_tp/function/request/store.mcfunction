# mart_tp:request/store
# Context: as the target. Input: $me (sender id), $type.

# Review fix: if this replaces someone else's request, tell that sender
# instead of leaving them waiting on a request that no longer exists.
execute if score @s mt.tp_from matches 1.. unless score @s mt.tp_from = $me mt.tmp run function mart_tp:request/displace

scoreboard players operation @s mt.tp_from = $me mt.tmp
scoreboard players operation @s mt.tp_type = $type mt.tmp
scoreboard players operation @s mt.tp_until = #now mt.tmp
scoreboard players operation @s mt.tp_until += #tp.timeout mt.cfg
