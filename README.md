### DSH工作区目录权限重置小工具

- DSH 在0.2.2 rc4前后的版本更新中，添加了新的工作区隔离策略：ACL 组合（Low Mandatory Level:(NW) + S-1-4- 能力 SID + Everyone:(DENY)(DC)）在 DSH 安装包里能搜到对应关键字。

- 会把工作区目录配置为低可信度，导致开发体验下降。但应该不影响打包后输出给用户的内容

- ai写了个bat，管理员运行即可恢复目录至正常状态

- 可以集成到工作流中，而我选择每次感觉不爽时手动执行

- 不保证代码质量，自担风险

##### keywords: icacls Mandatory Label\Low Mandatory Level:(OI)(CI)(NW) SeRelabelPrivilege
