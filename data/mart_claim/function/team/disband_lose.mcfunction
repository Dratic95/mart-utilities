# Macro args: k, d, x, z. Over the member's allowance: unclaimed.
$function mart_claim:admin/wipe_one {k:"$(k)",d:"$(d)",x:$(x),z:$(z)}
scoreboard players add $lost mt.tmp 1
