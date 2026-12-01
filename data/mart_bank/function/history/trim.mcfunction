# mart_bank:history/trim
# Drops the oldest entries until the log fits the configured size.
# Macro args: p.

$data remove storage mart_bank:data history[{p:$(p)}].log[0]
$execute store result score $n mt.tmp run data get storage mart_bank:data history[{p:$(p)}].log
execute if score $n mt.tmp > #bank.hist mt.cfg run function mart_bank:history/trim with storage mart:tmp lg
