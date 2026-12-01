# Macro args: k, t. $tic = 1 when chunk k still belongs to owner t (a team or,
# for admin/wipe, a player).
scoreboard players set $tic mt.tmp 0
$execute if data storage mart_claim:data chunks."$(k)"{o:$(t)} run scoreboard players set $tic mt.tmp 1
