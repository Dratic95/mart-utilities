# Macro args: t, k, a, b. Shows notice k to every member of team t that is
# online; with $oq = 1 offline members get it on their next join.
data modify storage mart:tmp nt set value {}
$data modify storage mart:tmp nt.k set value $(k)
$data modify storage mart:tmp nt.a set value $(a)
$data modify storage mart:tmp nt.b set value $(b)
$data modify storage mart:tmp otm set from storage mart_claim:data teams."$(t)".m
execute if data storage mart:tmp otm[0] run function mart_claim:team/over_tell_step
data remove storage mart:tmp otm
