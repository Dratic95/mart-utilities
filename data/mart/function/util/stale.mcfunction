# mart:util/stale
# Shared reply when a clicked menu no longer matches the current state.

tellraw @s ["",{"nbt":"prefix.mart","storage":"mart:const","interpret":true},{"text":"That menu is out of date. Please open it again.","color":"red"}]
