# mart_tp:poll
# Dispatches teleport triggers used this tick (called from mart:trigger/poll).

execute as @a[scores={tpa=1..}] at @s run function mart_tp:cmd/tpa
execute as @a[scores={tpahere=1..}] at @s run function mart_tp:cmd/tpahere
execute as @a[scores={tpaccept=1..}] at @s run function mart_tp:cmd/tpaccept
execute as @a[scores={tpdeny=1..}] at @s run function mart_tp:cmd/tpdeny
execute as @a[scores={tpcancel=1..}] at @s run function mart_tp:cmd/tpcancel
execute as @a[scores={home=1..}] at @s run function mart_tp:cmd/home
execute as @a[scores={homes=1..}] at @s run function mart_tp:cmd/homes
execute as @a[scores={sethome=1..}] at @s run function mart_tp:cmd/sethome
execute as @a[scores={delhome=1..}] at @s run function mart_tp:cmd/delhome
execute as @a[scores={warp=1..}] at @s run function mart_tp:cmd/warp
execute as @a[scores={warps=1..}] at @s run function mart_tp:cmd/warps
execute as @a[scores={rtp=1..}] at @s run function mart_tp:cmd/rtp
execute as @a[scores={spawn=1..}] at @s run function mart_tp:cmd/spawn
execute as @a[scores={back=1..}] at @s run function mart_tp:cmd/back

# Deaths: remember the death spot for /trigger back.
execute as @a[scores={mt.deaths=1..}] run function mart_tp:back/on_death
