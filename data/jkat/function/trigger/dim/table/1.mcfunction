# 轮询
$data modify storage jk:at dim.entry.id set from storage jk:at dim.l[$(c)]
function jkat:trigger/dim/table/2 with storage jk:at dim.entry

# 找到：跳出
execute if score #dim.found jkat.int matches 1 run return 0

# 没找到：继续循环
execute store result storage jk:at dim.temp.c int 1 run scoreboard players add #dim.c jkat.int 1
execute if score #dim.c jkat.int < #dim.n jkat.int run function jkat:trigger/dim/table/1 with storage jk:at dim.temp
