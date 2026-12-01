# mart_claim:view/start
# -----------------------------------------------------------------------------
# Remembers the claimed chunks in the 5x5 around @s and shows their edges as
# particles only @s can see, for $vt ticks. Colours: green yours, aqua trusted,
# gold server, red anyone else. Context: as/at the player.
# -----------------------------------------------------------------------------

execute unless function mart_claim:pos/here run return 0
scoreboard players operation $cme mt.tmp = @s mt.id
execute unless function mart_claim:lookup/setup run return 0
data modify storage mart:tmp vl set value []
scoreboard players set $vr mt.tmp -2
function mart_claim:view/row
data modify storage mart:tmp va set value {}
execute store result storage mart:tmp va.p int 1 run scoreboard players get @s mt.id
function mart_claim:view/save with storage mart:tmp va
scoreboard players operation @s mt.cl_view = $vt mt.tmp
