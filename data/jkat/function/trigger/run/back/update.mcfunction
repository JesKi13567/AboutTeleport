# 记录当前位置
function jkat:trigger/dim/self
scoreboard players operation @s jkat.last.d = #dim.id jkat.int
execute store result score @s jkat.last.x run data get entity @s Pos[0] 1
execute store result score @s jkat.last.y run data get entity @s Pos[1] 1
execute store result score @s jkat.last.z run data get entity @s Pos[2] 1
execute store result score @s jkat.last.rx run data get entity @s Rotation[0] 1
execute store result score @s jkat.last.ry run data get entity @s Rotation[1] 1
scoreboard players reset @s jkat.death.record

# 无敌保护
effect give @s resistance 5 4 true
