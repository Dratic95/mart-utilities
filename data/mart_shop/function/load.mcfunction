# mart_shop:load
# Creates the shop module's triggers, scores and storage (idempotent).

scoreboard objectives add shop trigger
scoreboard objectives add shopsell trigger
#> On stall/kiosk entities: shop id and owner id (0 = admin shop)
scoreboard objectives add mt.sid dummy
scoreboard objectives add mt.owner dummy
#> Menu page a player is looking at
scoreboard objectives add mt.page dummy

execute unless data storage mart_shop:data next_id run data modify storage mart_shop:data next_id set value 1
execute unless data storage mart_shop:data shops run data modify storage mart_shop:data shops set value []
