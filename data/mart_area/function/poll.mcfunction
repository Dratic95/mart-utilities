# mart_area:poll - dispatches area triggers used this tick.

execute as @a[scores={areas=1..}] at @s run function mart_area:cmd/areas
execute as @a[scores={areapos=1..}] at @s run function mart_area:cmd/areapos
execute as @a[scores={areareview=1..}] at @s run function mart_area:cmd/areareview
