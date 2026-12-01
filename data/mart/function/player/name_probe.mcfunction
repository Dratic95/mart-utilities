# mart:player/name_probe
# -----------------------------------------------------------------------------
# Reads the player's name into mart:tmp probe.name. A player head is rolled
# from mart:player_head (fill_player_head copies the game profile), read and
# deleted in this same function, so it never exists for a whole tick and can
# never be picked up.
# Also sets probe.safe to 1b when the name only uses [A-Za-z0-9_].
# Context: as/at the player.
# -----------------------------------------------------------------------------

data remove storage mart:tmp probe
loot spawn ~ ~ ~ loot mart:player_head
data modify storage mart:tmp probe.name set from entity @e[type=item,distance=..0.1,limit=1,nbt={Item:{components:{"minecraft:custom_data":{mt_probe:1b}}}}] Item.components."minecraft:profile".name
kill @e[type=item,distance=..0.1,nbt={Item:{components:{"minecraft:custom_data":{mt_probe:1b}}}}]

data modify storage mart:tmp probe.safe set value 0b
execute if data storage mart:tmp probe.name run function mart:player/safe_name
