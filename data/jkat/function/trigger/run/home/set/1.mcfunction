# 旧位置
$execute as @s[scores={jkat.home.d.$(n)=-1..}] store result storage jk:at score.id int 1 run scoreboard players get @s jkat.home.d.$(n)
$execute as @s[scores={jkat.home.d.$(n)=-1..}] run function jkat:trigger/dim/load with storage jk:at score
$execute as @s[scores={jkat.home.d.$(n)=-1..}] run data modify storage jk:at score.d set from storage jk:at dim.d
$execute as @s[scores={jkat.home.d.$(n)=-1..}] run function jkat:trigger/run/home/set/2 with storage jk:at score

function jkat:trigger/dim/self
$scoreboard players operation @s jkat.home.d.$(n) = #dim.id jkat.int
$execute store result score @s jkat.home.x.$(n) run data get entity @s Pos[0] 1
$execute store result score @s jkat.home.y.$(n) run data get entity @s Pos[1] 1
$execute store result score @s jkat.home.z.$(n) run data get entity @s Pos[2] 1
$execute store result score @s jkat.home.rx.$(n) run data get entity @s Rotation[0] 1
$execute store result score @s jkat.home.ry.$(n) run data get entity @s Rotation[1] 1

$tellraw @s [{storage: "jk:at", nbt: "txt.jkat", interpret: true, color: "gold"}, {storage: "jk:at", nbt: "txt.tellraw.home.set.success", interpret: true}, {text: " $(n)", color: "yellow"}, {storage: "jk:at", nbt: "txt.char.exclamation", interpret: true}]
