# Godot 项目规则

新建或修改场景、资源，或升级 Godot 版本前，读取并遵循 [场景与资源的保存规则](rules/godot-serialization.md)。用 `just check` 核对项目锁定的引擎版本。

该规则通过相对符号链接引用同级仓库 `../agent-modules/godot/rules/godot-serialization.md`。若链接不可用，仍应使用项目指定版本保存受影响的文件，验证再次保存没有额外差异，并将批量格式变更单独提交。
