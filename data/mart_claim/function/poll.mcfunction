# mart_claim:poll - dispatches land triggers used this tick.

execute as @a[scores={claim=1..}] at @s run function mart_claim:cmd/claim
execute as @a[scores={unclaim=1..}] at @s run function mart_claim:cmd/unclaim
execute as @a[scores={claims=1..}] at @s run function mart_claim:cmd/claims
execute as @a[scores={trust=1..}] at @s run function mart_claim:cmd/trust
execute as @a[scores={team=1..}] at @s run function mart_claim:cmd/team
