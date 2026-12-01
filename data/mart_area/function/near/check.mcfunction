# Macro args: an index entry (dim, nx, nz, nw, nd ...).
# Review fix (claims loop 3): "positioned" moves a whole-number x/z to the
# block centre (12 -> 12.5), so the macro ints get ".0" to mean the corner.
$execute if data storage mart_area:data hot[{id:$(id)}] run return 0
$execute in $(dim) positioned $(nx).0 -2048 $(nz).0 unless entity @a[dx=$(nw),dy=4096,dz=$(nd)] run return 0
$execute in $(dim) positioned $(nx).0 -2048 $(nz).0 as @a[dx=$(nw),dy=4096,dz=$(nd)] run tag @s add mt.near
$execute in $(dim) positioned $(nx).0 -2048 $(nz).0 if entity @a[dx=$(nw),dy=4096,dz=$(nd)] run data modify storage mart_area:data hot append from storage mart:tmp nl[0]
# Outline particles for the players near it (green with access, red without).
$execute in $(dim) positioned $(nx).0 -2048 $(nz).0 as @a[dx=$(nw),dy=4096,dz=$(nd),tag=!mt.cl_nobd] at @s run function mart_area:border/show with storage mart:tmp nl[0]
