# Macro args: o. Trust entry of owner o for the viewer (mart:tmp tb):
# $tr = 1 if there is one, $t = its rights (0 if none).
$execute store success score $tr mt.tmp run data get storage mart:tmp tb."$(o)"
$execute store result score $t mt.tmp run data get storage mart:tmp tb."$(o)"
