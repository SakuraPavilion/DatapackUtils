# 复制列表元素并输出到指定NBT存储
# Param - inputStorage[String] - 输入列表所在存储
# Param - inputNbtPath[NBTPath] - 输入列表所在NBT路径
# Param - index[int] - 元素下标
# Param - outputStorage[String] - 输出目标存储
# Param - outputNbtPath[NBTPath] - 输出目标NBT路径

$data modify storage $(outputStorage) $(outputNbtPath) set from storage $(inputStorage) $(inputNbtPath)[$(index)]
