# mart_bank:history/append
# Macro args: p, k, a, o (numbers only).

$execute unless data storage mart_bank:data history[{p:$(p)}] run data modify storage mart_bank:data history append value {p:$(p),log:[]}
$data modify storage mart_bank:data history[{p:$(p)}].log append value {k:$(k),a:$(a),o:$(o)}
$execute store result score $n mt.tmp run data get storage mart_bank:data history[{p:$(p)}].log
execute if score $n mt.tmp > #bank.hist mt.cfg run function mart_bank:history/trim with storage mart:tmp lg
