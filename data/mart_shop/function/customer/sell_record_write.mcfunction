# Macro args: id, slot, p, n, until (numbers).
$data remove storage mart_shop:data shops[{id:$(id)}].listings[{slot:$(slot)}].sold[{p:$(p)}]
$data modify storage mart_shop:data shops[{id:$(id)}].listings[{slot:$(slot)}].sold append value {p:$(p),n:$(n),until:$(until)}
