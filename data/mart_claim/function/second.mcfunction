# mart_claim:second
# -----------------------------------------------------------------------------
# Once a second: the pass for everyone not already checked every tick,
# respawns, explosion guard. Players in creative or spectator and staff with
# mt.bypass are never limited.
# -----------------------------------------------------------------------------

# The border strip comes from the config and is not covered by #rev.
execute unless score #cl.border_seen mt.tmp = #cl.border mt.cfg run function mart_claim:util/border_changed

# Anyone the rules stopped applying to gets everything back.
execute as @a[tag=mt.cl_mod] unless entity @s[gamemode=!creative,gamemode=!spectator,tag=!mt.bypass] run function mart_claim:enforce/release

execute as @e[type=player,gamemode=!creative,gamemode=!spectator,tag=!mt.bypass,tag=!mt.cl_fence] at @s run function mart_claim:enforce/second

function mart_claim:guard/second

# Teams over their land pool: end, remind or trim.
function mart_claim:team/over_tick

# Border particles for players next to the edge of claimed land.
execute as @a[tag=mt.cl_edge,tag=!mt.cl_nobd] at @s run function mart_claim:border/draw
