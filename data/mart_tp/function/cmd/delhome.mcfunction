# mart_tp:cmd/delhome
# /trigger delhome set <n> -> asks for confirmation before deleting home n

scoreboard players operation $slot mt.tmp = @s delhome
scoreboard players set @s delhome 0
scoreboard players enable @s delhome
execute unless score #on.tp mt.cfg matches 1 run return run function mart:util/disabled
function mart_tp:home/delete_ask
