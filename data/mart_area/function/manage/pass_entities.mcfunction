# mart_area:manage/pass_entities - pass holders may use entities ($arg 0 / 1).

execute unless score $arg mt.tmp matches 0..1 run return run function mart:util/stale
scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_area:manage/load_owned
execute if score $ok mt.tmp matches 0 run return 0
scoreboard players set $v mt.tmp 3
execute if data storage mart:tmp ar.pp store result score $v mt.tmp run data get storage mart:tmp ar.pp
scoreboard players operation $ve mt.tmp = $v mt.tmp
scoreboard players operation $ve mt.tmp %= #2 mt.const
scoreboard players operation $v mt.tmp -= $ve mt.tmp
scoreboard players operation $v mt.tmp += $arg mt.tmp
function mart_area:manage/pass_save
