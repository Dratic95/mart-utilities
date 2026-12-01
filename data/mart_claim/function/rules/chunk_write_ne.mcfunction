# Macro args: d, x, z. The chunk gets its own rules: entry from mart:tmp dne.
$data modify storage mart_claim:data chunks."$(d).$(x).$(z)".ne set from storage mart:tmp dne
$data modify storage mart_claim:data chunks."$(d).$(x).$(z)".c set value 1b
