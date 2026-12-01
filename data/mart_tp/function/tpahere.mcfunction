# mart_tp:tpahere
# OP SHORTCUT: /function mart_tp:tpahere {target:"Steve"}
# Same as mart_tp:tpa, but asks the named player to come to you.
# Context: as the op player.

execute unless entity @s[type=player] run return fail
scoreboard players set $target mt.tmp 0
$execute as @a[name="$(target)",limit=1] run scoreboard players operation $target mt.tmp = @s mt.id
execute if score $target mt.tmp matches 0 run return run tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"No online player has that name.","color":"red"}]
scoreboard players set $type mt.tmp 2
execute at @s run function mart_tp:request/send
