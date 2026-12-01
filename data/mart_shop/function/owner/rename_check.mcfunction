# mart_shop:owner/rename_check
# Reads the anvil name of the item in @s's main hand into mart:tmp nm.s.
# Returns 1 when it can be used; otherwise says why and returns 0.
# The stored custom_name is JSON text: an anvil name is a plain JSON string
# ("My Shop"); anything else (colours, other text parts) starts with "{".
# The name goes inside the label's JSON text by a macro, so it may not hold a
# double quote or a backslash (a JSON escape always has one), nor a section
# sign (old-style colour codes). Everything else, apostrophes too, is fine.

data remove storage mart:tmp nm
execute unless data entity @s SelectedItem.components."minecraft:custom_name" run return run function mart_shop:owner/rename_help
data modify storage mart:tmp nm.raw set from entity @s SelectedItem.components."minecraft:custom_name"
data modify storage mart:tmp nm.f set string storage mart:tmp nm.raw 0 1
data modify storage mart:tmp nm.q set value '"'
execute store success score $diff mt.tmp run data modify storage mart:tmp nm.q set from storage mart:tmp nm.f
execute if score $diff mt.tmp matches 1 run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"That name has colours or formatting. Use a plain name typed in an anvil.","color":"red"}]
execute if score $diff mt.tmp matches 1 run return 0
data modify storage mart:tmp nm.s set string storage mart:tmp nm.raw 1 -1
execute store result score $len mt.tmp run data get storage mart:tmp nm.s
execute if score $len mt.tmp matches 0 run return run function mart_shop:owner/rename_help
execute if score $len mt.tmp matches 33.. run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"Shop names can be at most 32 characters.","color":"red"}]
execute if score $len mt.tmp matches 33.. run return 0
data modify storage mart:tmp nm.r set from storage mart:tmp nm.s
scoreboard players set $i mt.tmp 0
scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:owner/rename_step
execute if score $ok mt.tmp matches 0 run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"Shop names can't contain \" or \\ or §.","color":"red"}]
execute if score $ok mt.tmp matches 0 run return 0
return 1
