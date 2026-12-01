# mart:player/join
# -----------------------------------------------------------------------------
# Runs for a player who has no mt.id score: a brand-new player, or a returning
# player whose name changed (scores are stored per name, while the registry is
# keyed by UUID, so the old record is found and reused).
# Context: as/at the player.
# -----------------------------------------------------------------------------

function mart:player/name_probe

data modify storage mart:tmp args set value {}
data modify storage mart:tmp args.uuid set from entity @s UUID
scoreboard players set $known mt.tmp 0
execute store result score $known mt.tmp run function mart:player/lookup_uuid with storage mart:tmp args

execute if score $known mt.tmp matches 1 run function mart:player/restore
execute if score $known mt.tmp matches 0 run function mart:player/register

scoreboard players reset @s mt.leave
function mart:player/reset_state
function mart:trigger/enable_self

execute if score $known mt.tmp matches 0 run function mart:player/welcome
execute if score $known mt.tmp matches 1 run function mart:player/notices
