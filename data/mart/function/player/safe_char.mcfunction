# mart:player/safe_char
# Macro args: c (one character, never a quote or backslash - see safe_step).
# Returns 1 if the character is in the allowed set.

$execute if data storage mart:const chars."$(c)" run return 1
return 0
