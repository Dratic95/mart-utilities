# mart_claim:team/pool
# util/stats for a team ($own): $n chunks the team owns, $al = what its pool
# allows, the members' allowances added together.
scoreboard players set $al mt.tmp 0
scoreboard players set $n mt.tmp 0
scoreboard players set $b mt.tmp 0
data modify storage mart:tmp tpl set value {}
execute store result storage mart:tmp tpl.o int 1 run scoreboard players get $own mt.tmp
function mart_claim:team/pool_m with storage mart:tmp tpl
execute if data storage mart:tmp tpm[0] run function mart_claim:team/pool_step
