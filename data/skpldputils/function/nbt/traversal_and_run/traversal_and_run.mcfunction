# 遍历并以指定函数运行
# Param - nbtStorage[id] - NBT所在命令存储
# Param - nbtPath[NBTPath] - NBT路径
# Param - resultExtraPath - 结果额外Nbt路径，可为空字符串，以'.'起始
# Param - varName[String] - 传参给调用函数的变量名称
# Param - function[id] - 将要调用的函数

$execute unless data storage $(nbtStorage) $(nbtPath) run return fail

# 获取列表长度
$execute store result score #traversing/size temp run data get storage $(nbtStorage) $(nbtPath)

# 存储到Nbt以作为index参数传递
execute \
    store result storage skpldputils:temp util.traversal_and_run.copy_element_params.index int 1 \
    run scoreboard players get #traversing temp

# 合并参数
$data modify storage skpldputils:temp util.traversal_and_run.copy_element_params merge value {inputStorage:"$(nbtStorage)", inputNbtPath:"$(nbtPath)", outputStorage:"skpldputils:temp", outputNbtPath:"util.traversal_and_run.result.$(varName)"}

# 调用复制函数
function skpldputils:copy_list_element with storage skpldputils:temp util.traversal_and_run.copy_element_params

# 对结果应用额外路径
$data modify storage skpldputils:temp util.traversal_and_run.result.$(varName) set from storage skpldputils:temp util.traversal_and_run.result.$(varName)$(resultExtraPath)

# 使用结果参数调用指定的函数
$function $(function) with storage skpldputils:temp util.traversal_and_run.result

# 清理
data remove storage skpldputils:temp util

# 增加下标
scoreboard players add #traversing temp 1

# 若未超出范围，继续遍历，否则清理
execute \
    if score #traversing temp >= #traversing/size temp \
    run return run function skpldputils:nbt/traversal_and_run/clear

$function skpldputils:nbt/traversal_and_run/traversal_and_run {nbtStorage:"$(nbtStorage)", nbtPath:"$(nbtPath)", resultExtraPath:"$(resultExtraPath)", varName:"$(varName)", function:"$(function)"}