# mart_claim:util/category
# After lookup/rights: $cat = 0 wilderness, 1 yours (or your team's),
# 2 server land, 3 land where you're trusted, 4 someone else's.

scoreboard players set $cat mt.tmp 0
execute if score $o mt.tmp matches -1 run return 0
scoreboard players set $cat mt.tmp 1
execute if score $o mt.tmp = $cme mt.tmp run return 0
execute if score $o mt.tmp = $cteam mt.tmp run return 0
scoreboard players set $cat mt.tmp 2
execute if score $o mt.tmp matches 0 run return 0
scoreboard players set $cat mt.tmp 3
execute if score $tr mt.tmp matches 1 run return 0
scoreboard players set $cat mt.tmp 4
