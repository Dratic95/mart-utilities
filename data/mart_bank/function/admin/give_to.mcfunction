# mart_bank:admin/give_to
# -----------------------------------------------------------------------------
# OP: /function mart_bank:admin/give_to {targets:"@a[distance=..10]",amount:100}
# Gives MB to every online player a selector (or a plain online name) picks:
# "@a" everyone, "@p" the nearest, "@a[distance=..10]" everyone nearby,
# "Steve" one online player. Each player is told and it goes in their history
# as "Added by an admin". The op gets a summary. For offline players use
# admin/give with their name.
# Context: as the op (the summary goes to @s).
# -----------------------------------------------------------------------------

$scoreboard players set $sga mt.tmp $(amount)
execute unless score $sga mt.tmp matches 1.. run return run function mart_bank:admin/bad_amount
scoreboard players set $sgn mt.tmp 0
scoreboard players set $sgf mt.tmp 0
$execute as $(targets) run function mart_bank:admin/give_to_one
execute if score $sgn mt.tmp matches 0 if score $sgf mt.tmp matches 0 run return run tellraw @s ["",{"nbt":"prefix.bank","storage":"mart:const","interpret":true},{"text":"No online players matched, so nobody was paid.","color":"red"}]
execute if score $sgn mt.tmp matches 1.. run tellraw @s ["",{"nbt":"prefix.bank","storage":"mart:const","interpret":true},{"text":"Gave ","color":"gray"},{"score":{"name":"$sga","objective":"mt.tmp"},"color":"yellow"},{"text":" MB to ","color":"gray"},{"score":{"name":"$sgn","objective":"mt.tmp"},"color":"white"},{"text":" player(s).","color":"gray"}]
execute if score $sgf mt.tmp matches 1.. run tellraw @s ["",{"nbt":"prefix.bank","storage":"mart:const","interpret":true},{"score":{"name":"$sgf","objective":"mt.tmp"},"color":"white"},{"text":" player(s) were skipped: it would put them over the balance limit.","color":"red"}]
return run scoreboard players get $sgn mt.tmp
