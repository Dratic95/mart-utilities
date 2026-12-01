# mart_shop:poll - dispatches shop triggers used this tick.

execute as @a[scores={shop=1..}] at @s run function mart_shop:cmd/shop
execute as @a[scores={shopsell=1..}] at @s run function mart_shop:cmd/shopsell
