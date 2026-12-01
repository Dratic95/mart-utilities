# mart:util/chain_restore
# Puts maxCommandChainLength back to the value it had before chain_raise.

execute unless data storage mart:config prev_chain run return 0
function mart:util/chain_restore_m with storage mart:config
data remove storage mart:config prev_chain
