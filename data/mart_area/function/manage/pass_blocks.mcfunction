# mart_area:manage/pass_blocks - pass holders' block level ($arg 0 none, 1 use, 2 build).

execute unless score $arg mt.tmp matches 0..2 run return run function mart:util/stale
scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_area:manage/load_owned
execute if score $ok mt.tmp matches 0 run return 0
scoreboard players set $v mt.tmp 3
execute if data storage mart:tmp ar.pp store result score $v mt.tmp run data get storage mart:tmp ar.pp
scoreboard players operation $ve mt.tmp = $v mt.tmp
scoreboard players operation $ve mt.tmp %= #2 mt.const
scoreboard players operation $v mt.tmp = $arg mt.tmp
scoreboard players operation $v mt.tmp *= #2 mt.const
scoreboard players operation $v mt.tmp += $ve mt.tmp
function mart_area:manage/pass_save
