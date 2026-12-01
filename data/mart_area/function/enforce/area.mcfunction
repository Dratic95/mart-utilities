# Review fix (claims loop 3): "positioned" moves a whole-number x/z to the
# block centre (12 -> 12.5), so the macro ints get ".0" to mean the corner.
# Macro args: a hot index entry. Runs the zone check for near players inside
# this area's lock box (the core box plus the no-interact strip).
$execute in $(dim) positioned $(lx).0 -2048 $(lz).0 as @a[tag=mt.near,tag=!mt.bypass,dx=$(lw),dy=4096,dz=$(ld)] at @s run function mart_area:enforce/in_zone with storage mart:tmp hl[0]
