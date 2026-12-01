# Macro args: p. Adds member p's allowance min(free + bought, max) to $al.
scoreboard players set $pb mt.tmp 0
$execute store result score $pb mt.tmp run data get storage mart_claim:data owners."$(p)".b
scoreboard players operation $pa mt.tmp = #cl.free mt.cfg
scoreboard players operation $pa mt.tmp += $pb mt.tmp
scoreboard players operation $pa mt.tmp < #cl.max mt.cfg
scoreboard players operation $al mt.tmp += $pa mt.tmp
