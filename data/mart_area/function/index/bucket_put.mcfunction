# Macro args: c, x, z (region key parts). Appends mart:tmp ie to that bucket.
$execute store success score $bkx mt.tmp run data modify storage mart_area:data ib[{k:"$(c).$(x).$(z)"}].e append from storage mart:tmp ie
$execute if score $bkx mt.tmp matches 0 run data modify storage mart_area:data ib append value {k:"$(c).$(x).$(z)",e:[]}
execute if score $bkx mt.tmp matches 0 run data modify storage mart_area:data ib[-1].e append from storage mart:tmp ie
