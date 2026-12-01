# mart:util/chain_raise
# Raises maxCommandChainLength to 4,194,304 if it is lower, remembering the
# value it had (mart:config prev_chain) so it can be put back.
# Takes effect from the next command run (this one started with the old limit).

execute store result score $mcl mt.tmp run gamerule maxCommandChainLength
execute if score $mcl mt.tmp matches 4194304.. run return 0
execute unless data storage mart:config prev_chain store result storage mart:config prev_chain int 1 run scoreboard players get $mcl mt.tmp
gamerule maxCommandChainLength 4194304
