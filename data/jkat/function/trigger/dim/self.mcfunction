# 当前维度
scoreboard players reset #dim.id jkat.int
execute if dimension overworld run scoreboard players set #dim.id jkat.int 0
execute if dimension the_nether run scoreboard players set #dim.id jkat.int -1
execute if dimension the_end run scoreboard players set #dim.id jkat.int 1
execute unless score #dim.id jkat.int matches -1.. run function jkat:trigger/dim/table/0
