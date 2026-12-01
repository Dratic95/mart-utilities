# mart_bank:cmd/baltop - /trigger baltop

scoreboard players set @s baltop 0
scoreboard players enable @s baltop
execute unless score #on.bank mt.cfg matches 1 run return run function mart:util/disabled
function mart_bank:top/show
