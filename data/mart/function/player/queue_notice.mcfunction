# mart:player/queue_notice
# Queues a notice for a player who may be offline. It is shown on next join.
# Macro args: p (player id), k (kind), a, b (kind-specific numbers).

$data modify storage mart:players list[{id:$(p)}].notes append value {k:$(k),a:$(a),b:$(b)}
