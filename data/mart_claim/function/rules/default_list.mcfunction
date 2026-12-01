# Macro args: o. Copies the chunk list of owner o into mart:tmp dl.
$data modify storage mart:tmp dl set from storage mart_claim:data owners."$(o)".c
