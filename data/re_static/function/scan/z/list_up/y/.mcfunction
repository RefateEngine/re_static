function re_static:scan/z/list_up/run/

# zも処理
scoreboard players operation #re_static_z re_static = #re_static_save_z re_static
function re_static:scan/z/list_up/z/
# まだ処理があればループ
# 残りを減らす前の値で次へ進むか決める（減らした後で決めると、pos2 側の端の列を調べずに終わる）
scoreboard players operation #re_static_prev re_static = #re_static_y re_static
execute if score #re_static_y re_static matches 1.. run scoreboard players remove #re_static_y re_static 1
execute if score #re_static_prev re_static matches 1.. positioned ~ ~1 ~ run return run function re_static:scan/z/list_up/y/

execute if score #re_static_y re_static matches ..-1 run scoreboard players add #re_static_y re_static 1
execute if score #re_static_prev re_static matches ..-1 positioned ~ ~-1 ~ run return run function re_static:scan/z/list_up/y/

