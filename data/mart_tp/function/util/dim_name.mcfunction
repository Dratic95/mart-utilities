# mart_tp:util/dim_name
# Friendly name of the current dimension -> mart:tmp dn.
# Context: positioned in the dimension to describe.

data modify storage mart:tmp dn set value "Other dimension"
execute if dimension minecraft:overworld run data modify storage mart:tmp dn set value "Overworld"
execute if dimension minecraft:the_nether run data modify storage mart:tmp dn set value "Nether"
execute if dimension minecraft:the_end run data modify storage mart:tmp dn set value "End"
