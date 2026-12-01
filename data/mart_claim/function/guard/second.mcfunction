# mart_claim:guard/second
# -----------------------------------------------------------------------------
# Explosions near claimed land whose owner hasn't allowed them: primed TNT and
# lit TNT minecarts are put out (every tick, in mart_claim:tick), creepers
# lose their blast. A hissing creeper needs 1.5 s, so once a second is in time.
# Creepers only blow up next to players, so only those near players are seen.
# -----------------------------------------------------------------------------

# Review fix (loop 1): TNT moved to mart_claim:tick. A fuse can be as short
# as 10 ticks when another blast lights it, too short for this pass.
execute as @a at @s as @e[type=creeper,tag=!mt.cl_defused,distance=..24] at @s if function mart_claim:guard/protected run function mart_claim:guard/defuse_creeper
