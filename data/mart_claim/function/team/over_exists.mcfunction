# Macro args: t. $oex = 1 if team t still exists.
scoreboard players set $oex mt.tmp 0
$execute if data storage mart_claim:data teams."$(t)" run scoreboard players set $oex mt.tmp 1
