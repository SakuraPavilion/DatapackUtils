# 将指定Nbt值与输入值相加

# inputStorage[String] - 输入NBT存储
# inputNbtPath[NBTPath] - 输入NBT路径
# inputScale[Float] - 输入值缩放
# value[Number(String)] - 参与计算的值
# valueScale[Float] - 参与值的缩放
# outputType[Type] - 结果值类型
# outputScale[Float] - 结果值缩放
# operatorType[String] - 操作类型

$execute unless data storage $(inputStorage) $(inputNbtPath) run return fail

# 收集输入与计算值
$execute store result score #nbt_computer/A temp run data get storage $(inputStorage) $(inputNbtPath) $(inputScale)
$data modify storage skpldputils:temp nbt_computer.b set value $(value)

#计算并返回
$execute store result score #nbt_computer/B temp run data get storage skpldputils:temp nbt_computer.b $(valueScale)
$execute store result storage $(inputStorage) $(inputNbtPath) $(outputType) $(outputScale) run scoreboard players operation #nbt_computer/A temp $(operatorType) #nbt_computer/B temp

data remove storage skpldputils:temp nbt_computer
scoreboard players reset #nbt_computer/A temp
scoreboard players reset #nbt_computer/B temp