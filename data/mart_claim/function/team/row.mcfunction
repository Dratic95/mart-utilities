# mart_claim:team/row
# One member. Macro args: p, r. Buttons depend on the viewer's role
# ($vrole) and theirs: officers may kick members, the leader manages everyone.

$scoreboard players set $rr mt.tmp $(r)
$scoreboard players set $rp mt.tmp $(p)
data modify storage mart:tmp rw set value {role:"member"}
execute if score $rr mt.tmp matches 1 run data modify storage mart:tmp rw.role set value "officer"
execute if score $rr mt.tmp matches 2 run data modify storage mart:tmp rw.role set value "leader"
$data modify storage mart:tmp rw.p set value $(p)
scoreboard players operation $code mt.tmp = $rp mt.tmp
scoreboard players add $code mt.tmp 70700000
execute store result storage mart:tmp rw.kick int 1 run scoreboard players get $code mt.tmp
scoreboard players add $code mt.tmp 200000
execute store result storage mart:tmp rw.up int 1 run scoreboard players get $code mt.tmp
scoreboard players add $code mt.tmp 100000
execute store result storage mart:tmp rw.down int 1 run scoreboard players get $code mt.tmp
scoreboard players add $code mt.tmp 100000
execute store result storage mart:tmp rw.lead int 1 run scoreboard players get $code mt.tmp
execute if score $rp mt.tmp = $vme mt.tmp run return run function mart_claim:team/row_plain with storage mart:tmp rw
execute if score $vrole mt.tmp matches 2 if score $rr mt.tmp matches 0 run return run function mart_claim:team/row_lead0 with storage mart:tmp rw
execute if score $vrole mt.tmp matches 2 if score $rr mt.tmp matches 1 run return run function mart_claim:team/row_lead1 with storage mart:tmp rw
execute if score $vrole mt.tmp matches 1 if score $rr mt.tmp matches 0 run return run function mart_claim:team/row_officer with storage mart:tmp rw
function mart_claim:team/row_plain with storage mart:tmp rw
