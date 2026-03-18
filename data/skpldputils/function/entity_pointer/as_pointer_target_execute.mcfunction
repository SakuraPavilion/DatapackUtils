# 使自身携带的指定ID实体指针的目标执行execute子命令
# *注意，该方法在执行子命令前只更改了上下文中的执行者！
#
# id - 实体指针的ID
# subcommand - 实体指针的目标即将执行的子命令
#
# 返回值: 运行结果

$return run execute on passengers as @s[tag=util.entity_pointer.$(id)] on passengers on origin $(subcommand)