# home >= 1
scoreboard players operation @s jkat.num = @s jkat.home
scoreboard players reset @s jkat.home

execute store result storage jk:at score.n int 1 run scoreboard players get @s jkat.num
execute if score @s jkat.num <= #NUM.home jkat.int run return run function jkat:trigger/run/home/check/1 with storage jk:at score
function jkat:trigger/run/home/check/2 with storage jk:at score
