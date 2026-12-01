# mart_claim:util/acting
# -----------------------------------------------------------------------------
# The land @s is managing: their own, their team's (any member; officer-only
# actions check $role themselves), or (staff only) the one picked with
# [Moderate this land]. Output: $own, $role (2 for your own land and staff).
# Returns 0 (and says why) when @s may no longer manage it.
# -----------------------------------------------------------------------------

scoreboard players operation $own mt.tmp = @s mt.id
scoreboard players set $role mt.tmp 2
execute unless score @s mt.cl_as = @s mt.cl_as run return 1
execute if score @s mt.cl_as = @s mt.id run return 1
execute if score @s mt.cl_as matches 1000001.. if function mart_claim:team/is_mine run return run function mart_claim:team/acting
execute unless entity @s[tag=mt.mod] unless entity @s[tag=mt.admin] run return run function mart_claim:util/no_mod
scoreboard players operation $own mt.tmp = @s mt.cl_as
return 1
