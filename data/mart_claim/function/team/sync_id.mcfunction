# Syncs the online player whose id is $tjp (if they are online).
execute as @a if score @s mt.id = $tjp mt.tmp run function mart_claim:team/sync
# Their menus now act on their new land (team or own), not a stale target
# (review fix, teams loop 1).
execute as @a if score @s mt.id = $tjp mt.tmp run function mart_claim:util/as_default
