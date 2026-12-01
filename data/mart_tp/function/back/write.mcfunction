# Macro args: p. Stores mart:tmp bkp as player p's /back location.
$data remove storage mart_tp:data back[{p:$(p)}]
data modify storage mart_tp:data back append from storage mart:tmp bkp
