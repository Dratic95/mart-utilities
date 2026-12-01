# Macro args: d, x, z. Copies the record of chunk d.x.z into mart:tmp ce; the
# copy is removed first, so it is missing exactly when the chunk is unclaimed.
data remove storage mart:tmp ce
$data modify storage mart:tmp ce set from storage mart_claim:data chunks."$(d).$(x).$(z)"
