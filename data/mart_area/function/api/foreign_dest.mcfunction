# mart_area:api/foreign_dest
# Used for shop stalls and kiosks: 1 if mart:tmp dest.{dim,bx,bz} lies inside
# an active area owned by someone other than @s, else 0.
# Review fix: uses its own scratch (mart:tmp fo) so it never overwrites the
# caller's loaded area (mart:tmp ar / $aid), e.g. while placing a kiosk.

execute if entity @s[tag=mt.bypass] run return 0
function mart_area:query/at
execute if score $qhit mt.tmp matches 0 run return 0
data modify storage mart:tmp fo set value {}
execute store result storage mart:tmp fo.id int 1 run scoreboard players get $qhit mt.tmp
scoreboard players set $ao mt.tmp 0
function mart_area:api/foreign_owner with storage mart:tmp fo
execute if score $ao mt.tmp = @s mt.id run return 0
return 1
