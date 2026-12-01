# mart_bank:api/get
# Reads a balance. Macro args: id. Output: $bal.

$scoreboard players operation $bal mt.tmp = #$(id) mt.bal
