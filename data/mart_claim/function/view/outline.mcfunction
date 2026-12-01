# Macro args: x, z (north-west corner of the chunk). The colour is passed on
# separately, so view/edges only has one cached copy per colour.
# Review fix (claims loop 3): "positioned" moves a whole-number x/z to the
# block centre (12 -> 12.5), so the macro ints get ".0" to mean the corner.
$execute positioned $(x).0 ~0.2 $(z).0 run function mart_claim:view/edges with storage mart:tmp vl[0]
