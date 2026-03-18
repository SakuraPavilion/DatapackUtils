# 使指定ID全局实体指针的目标执行一个命令
# *注意，该方法在执行命令时只会更改上下文中的执行者！
#
# id - 实体指针的ID
# command - 实体指针的目标即将执行的命令
#
# 返回值: 运行结果

$return run function util:global_entity_pointer/as_pointer_target_execute {id:"$(id)", subcommand:"run $(command)"}