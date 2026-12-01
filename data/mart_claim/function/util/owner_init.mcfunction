# Macro args: o. Creates the land record of owner o if it doesn't exist yet
# (no chunks, nothing bought, visitors get nothing and may enter, explosions
# blocked).
$execute unless data storage mart_claim:data owners."$(o)" run data modify storage mart_claim:data owners."$(o)" set value {n:0,b:0,v:0,x:0b,ne:0b,c:[],t:[]}
