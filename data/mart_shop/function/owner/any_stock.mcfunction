# Returns 1 if any listing of the loaded shop still has stock.
data modify storage mart:tmp cnt set from storage mart:tmp shop.listings
execute store result score $n mt.tmp run data get storage mart:tmp cnt
execute store result score $z mt.tmp run data remove storage mart:tmp cnt[{stock:0}]
data remove storage mart:tmp cnt
execute if score $z mt.tmp < $n mt.tmp run return 1
return 0
