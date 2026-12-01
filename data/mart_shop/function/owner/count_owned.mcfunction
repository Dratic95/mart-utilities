# Macro args: p. Returns how many player shops p owns (removes them from a
# scratch copy in mart:tmp cnt; data remove reports how many it removed).
$return run data remove storage mart:tmp cnt[{owner:$(p),admin:0b}]
