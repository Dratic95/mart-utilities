# mart_claim:claim/try
# -----------------------------------------------------------------------------
# Claims the selected chunk (mt.cl_sx, sz, sd) for @s after every check: it is
# within 3 chunks of @s, the dimension allows claims, nobody owns it, it isn't
# part of another player's area, every owner it touches trusts @s (when
# neighbour consent is on) and @s has chunks left. Context: as/at the player.
# -----------------------------------------------------------------------------

#> Near @s now (a map can be a while old)
execute unless function mart_claim:pos/here run return 0
execute unless score $dc mt.tmp = @s mt.cl_sd run return run function mart_claim:claim/too_far
scoreboard players operation $kdx mt.tmp = @s mt.cl_sx
scoreboard players operation $kdx mt.tmp -= $cx mt.tmp
scoreboard players operation $kdz mt.tmp = @s mt.cl_sz
scoreboard players operation $kdz mt.tmp -= $cz mt.tmp
execute unless score $kdx mt.tmp matches -3..3 run return run function mart_claim:claim/too_far
execute unless score $kdz mt.tmp matches -3..3 run return run function mart_claim:claim/too_far
execute unless function mart_claim:claim/dim_ok run return run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"Land can't be claimed in this dimension.","color":"red"}]

#> Nobody owns it yet
scoreboard players operation $cme mt.tmp = @s mt.id
function mart_claim:lookup/setup
scoreboard players operation $qx mt.tmp = @s mt.cl_sx
scoreboard players operation $qz mt.tmp = @s mt.cl_sz
function mart_claim:lookup/rights
# Team members claim for their team.
scoreboard players operation $cown mt.tmp = $cme mt.tmp
execute if score $cteam mt.tmp matches 1000001.. run scoreboard players operation $cown mt.tmp = $cteam mt.tmp
execute if score $o mt.tmp = $cme mt.tmp run return run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"That chunk is already yours.","color":"gray"}]
execute if score $o mt.tmp = $cteam mt.tmp run return run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"That chunk already belongs to your team.","color":"gray"}]
execute unless score $o mt.tmp matches -1 run return run function mart_claim:claim/taken
data modify storage mart:tmp cw set value {}
data modify storage mart:tmp cw.d set from storage mart:tmp rq.d
data modify storage mart:tmp cw.x set from storage mart:tmp rq.x
data modify storage mart:tmp cw.z set from storage mart:tmp rq.z
execute store result storage mart:tmp cw.o int 1 run scoreboard players get $cown mt.tmp
execute store result storage mart:tmp cw.by int 1 run scoreboard players get $cme mt.tmp

#> Not part of someone else's area (or its no-interact strip)
function mart_claim:claim/area_check
execute if score $ahit mt.tmp matches 1.. run return run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"That chunk is part of area #","color":"red"},{"score":{"name":"$ahit","objective":"mt.tmp"},"color":"white"},{"text":" or its no-interact strip, which belongs to someone else.","color":"red"}]

#> Every owner it touches agrees (by trusting @s)
scoreboard players set $nhit mt.tmp -1
execute if score #cl.consent mt.cfg matches 1 unless entity @s[tag=mt.bypass] run function mart_claim:claim/neighbours
execute unless score $nhit mt.tmp matches -1 run return run function mart_claim:claim/neighbour_msg

#> Chunks left
scoreboard players operation $own mt.tmp = $cown mt.tmp
function mart_claim:util/stats
# (Review fix, teams loop 1: one sentence for solo players, one for team members,
# instead of a "your (team's)" mash-up.)
execute if score $n mt.tmp >= $al mt.tmp run return run function mart_claim:claim/full

#> Claim it
function mart_claim:util/owner_init with storage mart:tmp cw
function mart_claim:claim/write with storage mart:tmp cw
function mart_claim:util/bump
scoreboard players add $n mt.tmp 1
tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"Claimed chunk ","color":"green"},{"nbt":"cw.x","storage":"mart:tmp","color":"white"},{"text":", ","color":"green"},{"nbt":"cw.z","storage":"mart:tmp","color":"white"},{"text":". You have ","color":"green"},{"score":{"name":"$n","objective":"mt.tmp"},"color":"white"},{"text":" of ","color":"green"},{"score":{"name":"$al","objective":"mt.tmp"},"color":"white"},{"text":" chunks claimed.","color":"green"}]
scoreboard players set $vt mt.tmp 100
function mart_claim:view/start
