# d 字符串
data modify storage jk:at dim.d set from entity @s Dimension

# n 总量 c 索引 id 实际值
scoreboard players reset #dim.found jkat.int
scoreboard players reset #dim.id jkat.int
scoreboard players set #dim.c jkat.int 0
execute store result score #dim.n jkat.int run data get storage jk:at dim.l
execute store result storage jk:at dim.temp.c int 1 run scoreboard players get #dim.c jkat.int
function jkat:trigger/dim/table/1 with storage jk:at dim.temp

# 新维度
execute if score #dim.found jkat.int matches 1 run return 0
scoreboard players operation #dim.id jkat.int = #dim.n jkat.int
scoreboard players add #dim.id jkat.int 1
execute store result storage jk:at dim.entry.id int 1 run scoreboard players get #dim.id jkat.int
function jkat:trigger/dim/table/new with storage jk:at dim.entry
