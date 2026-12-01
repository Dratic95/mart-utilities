# Macro args: an index entry. @a with a box is limited to that dimension,
# which @s alone would not be, hence the temporary tag mt.a_now.
$execute in $(dim) positioned $(nx).0 -2048 $(nz).0 if entity @a[tag=mt.a_now,dx=$(nw),dy=4096,dz=$(nd)] run function mart_area:near/now_hit with storage mart:tmp nn[0]
