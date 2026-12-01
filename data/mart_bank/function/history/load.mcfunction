# Macro args: p. Copies the player's log into mart:tmp hs.log.
$data modify storage mart:tmp hs.log set from storage mart_bank:data history[{p:$(p)}].log
