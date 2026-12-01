# Macro args: from, to. Input: $amt (already validated by api/transfer).
$scoreboard players operation #$(from) mt.bal -= $amt mt.tmp
$scoreboard players operation #$(to) mt.bal += $amt mt.tmp
