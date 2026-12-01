# Macro args: i (position of ':'), j (i + 1).
$data modify storage mart:tmp split.ns set string storage mart:tmp split.id 0 $(i)
$data modify storage mart:tmp split.path set string storage mart:tmp split.id $(j)
return 1
