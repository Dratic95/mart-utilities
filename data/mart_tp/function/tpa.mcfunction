# mart_tp:tpa
# -----------------------------------------------------------------------------
# OP SHORTCUT: /function mart_tp:tpa {target:"Steve"}
# Sends a normal TPA request to a player by name. Regular players use
# /trigger tpa (they can't run /function). All the usual rules apply.
# (Review fix, loop 1: this name-based entry point was in the plan.)
# Context: as the op player.
# -----------------------------------------------------------------------------

execute unless entity @s[type=player] run return fail
scoreboard players set $target mt.tmp 0
$execute as @a[name="$(target)",limit=1] run scoreboard players operation $target mt.tmp = @s mt.id
execute if score $target mt.tmp matches 0 run return run tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"No online player has that name.","color":"red"}]
scoreboard players set $type mt.tmp 1
execute at @s run function mart_tp:request/send
