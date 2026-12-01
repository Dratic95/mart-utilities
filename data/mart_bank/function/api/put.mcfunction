# mart_bank:api/put
# Writes a balance. Macro args: id. Input: $bal.

$scoreboard players operation #$(id) mt.bal = $bal mt.tmp
