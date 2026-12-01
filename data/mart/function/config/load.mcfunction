# mart:config/load
# -----------------------------------------------------------------------------
# Merges the built-in defaults with whatever the admin already saved in
# mart:config settings. Saved values always win; only missing keys are added.
# -----------------------------------------------------------------------------

function mart:config/defaults
data modify storage mart:tmp merged set from storage mart:tmp defaults
data modify storage mart:tmp merged merge from storage mart:config settings
data modify storage mart:config settings set from storage mart:tmp merged
data remove storage mart:tmp defaults
data remove storage mart:tmp merged

function mart:config/apply
