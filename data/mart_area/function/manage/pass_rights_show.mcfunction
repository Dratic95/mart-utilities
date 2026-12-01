# mart_area:manage/pass_rights_show
# What pass holders may do inside the area where it lies on the owner's
# claimed land (claims would otherwise treat them as visitors).
# Input: mart:tmp ar.

scoreboard players set $v mt.tmp 3
execute if data storage mart:tmp ar.pp store result score $v mt.tmp run data get storage mart:tmp ar.pp
data modify storage mart:tmp ed set value {}
function mart_claim:rules/colors
function mart_area:manage/pass_rights_m with storage mart:tmp ed
