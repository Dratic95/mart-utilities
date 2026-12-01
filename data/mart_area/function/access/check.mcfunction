# mart_area:access/check
# -----------------------------------------------------------------------------
# May player p be inside area id? Yes for the owner, a pass holder whose pass
# has not run out, or someone the owner gave free access (a 100% deal).
# Macro args: id, p. Returns 1 or 0. Also leaves the pass end in $pu.
# -----------------------------------------------------------------------------

scoreboard players set $pu mt.tmp 0
$execute store result score $ao mt.tmp run data get storage mart_area:data areas[{id:$(id)}].owner
$execute if score $ao mt.tmp matches $(p) run return 1
$execute store result score $pu mt.tmp run data get storage mart_area:data areas[{id:$(id)}].passes[{p:$(p)}].until
execute if score $pu mt.tmp > #now mt.tmp run return 1
scoreboard players set $pu mt.tmp 0
$data modify storage mart:tmp dl set from storage mart_area:data areas[{id:$(id)}].deals
$scoreboard players set $who mt.tmp $(p)
scoreboard players set $dslot mt.tmp 0
function mart_deals:discount/best
execute if score $dtype mt.tmp matches 2 run return 1
return 0
