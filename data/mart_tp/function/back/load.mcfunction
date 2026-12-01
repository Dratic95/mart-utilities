# Macro args: p. Copies player p's /back location into mart:tmp dest.
$data modify storage mart:tmp dest set from storage mart_tp:data back[{p:$(p)}]
