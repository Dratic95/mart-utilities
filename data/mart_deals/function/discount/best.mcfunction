# mart_deals:discount/best
# -----------------------------------------------------------------------------
# Finds the best discount in mart:tmp dl (a copy of a deals list) for player
# $who on item slot $dslot (0 for areas). Expired entries are ignored.
# Output: $dtype (0 none, 1 percent, 2 free), $dpct (best percentage).
# -----------------------------------------------------------------------------

scoreboard players set $dtype mt.tmp 0
scoreboard players set $dpct mt.tmp 0
execute if data storage mart:tmp dl[0] run function mart_deals:discount/best_step
data remove storage mart:tmp dl
