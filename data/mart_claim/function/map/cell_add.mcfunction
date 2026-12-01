# Macro args: c, lc, l, h (fixed strings from map/cell), x, z, code (numbers).
$data modify storage mart:tmp mr append value '{"text":"■","color":"$(c)","hoverEvent":{"action":"show_text","contents":[{"text":"$(l)","color":"$(lc)"},{"text":"\\nChunk $(x), $(z)\\n$(h)","color":"gray"}]},"clickEvent":{"action":"run_command","value":"/trigger mt.click set $(code)"}}'
