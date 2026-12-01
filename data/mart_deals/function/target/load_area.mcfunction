# Macro args: id. Only active (approved) areas take deals.
$data modify storage mart:tmp tg set from storage mart_area:data areas[{id:$(id),status:1}]
