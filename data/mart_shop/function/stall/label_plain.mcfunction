# Macro args: owner (number), sn (shop name, checked safe; see label_args).
$data modify entity @s text set value "[{\"text\":\"Player #$(owner)\",\"color\":\"gold\",\"bold\":true},{\"text\":\"\\n$(sn)\",\"color\":\"white\",\"bold\":false},{\"text\":\"\\nRight-click to browse\",\"color\":\"gray\",\"italic\":true,\"bold\":false}]"
