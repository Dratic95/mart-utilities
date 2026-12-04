# mart_shop:util/per_text
# Wording for a bundle size. Macro args: per (items the price buys).
# Output: mart:tmp ps.ut (" each" or " for 16", after a price) and ps.rt
# ("" or "  per 16", for shop rows).

data modify storage mart:tmp ps set value {ut:" each",rt:""}
$scoreboard players set $ptx mt.tmp $(per)
$execute if score $ptx mt.tmp matches 2.. run data modify storage mart:tmp ps.ut set value " for $(per)"
$execute if score $ptx mt.tmp matches 2.. run data modify storage mart:tmp ps.rt set value "  per $(per)"
