# mart:staff/route
# Staff clicks (800-899). Moderators only; every action checks the tag again.

execute unless entity @s[tag=mt.mod] run return run function mart:util/no_permission
execute if score $act mt.tmp matches 800 run return run function mart:staff/menu
execute if score $act mt.tmp matches 801 run return run function mart:staff/pick
execute if score $act mt.tmp matches 802 run return run function mart:staff/promote
function mart:util/stale
