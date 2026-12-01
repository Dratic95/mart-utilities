# The rules editor for chunk mart:tmp cw (read again, it may just have changed).
function mart_claim:lookup/chunk with storage mart:tmp cw
execute store result score $v mt.tmp run data get storage mart:tmp ce.v
data modify storage mart:tmp ed set value {src:"It follows the land rules."}
execute if data storage mart:tmp ce{c:1b} run data modify storage mart:tmp ed.src set value "It has its own rules."
data modify storage mart:tmp ed.x set from storage mart:tmp cw.x
data modify storage mart:tmp ed.z set from storage mart:tmp cw.z
function mart_claim:rules/colors
data modify storage mart:tmp ed merge value {y:"green",nn:"gray"}
execute if data storage mart:tmp ce{ne:1b} run data modify storage mart:tmp ed merge value {y:"gray",nn:"green"}
function mart_claim:rules/chunk_show_m with storage mart:tmp ed
