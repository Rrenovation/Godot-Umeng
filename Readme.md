# Godot-Umeng Plugin

适用于 Godot 4.4+ 的友盟（Umeng）统计分析插件。

## 功能

- 集成友盟统计分析 SDK
- 支持 Android 平台

## 安装

1.  将 `addons/umeng` 文件夹复制到您 Godot 项目的 `addons` 目录下。
2.  在 Godot 编辑器中，打开 `项目` -> `项目设置` -> `插件` 选项卡。
3.  找到名为 `Umeng Analytics` 的插件并将其状态设置为 `激活`。

## 使用方法 (GDScript)

由于插件会自动将 `Umeng` 注册为全局单例（AutoLoad），您可以在项目的任何脚本中直接访问它。

建议在项目启动时的主脚本中（例如，一个您自己创建并设置为自动加载的脚本）初始化SDK。

```gdscript
# global.gd (Auto-loaded script)

extends Node

func _ready():
    # 检查是否在 Android 平台上运行
    if OS.get_name() == "Android":
        # 预初始化 SDK
        # 将 "您的appkey" 和 "您的渠道" 替换为您的真实信息
        Umeng.preInit("您的appkey", "您的渠道")
        
        # 初始化 SDK
        Umeng.initSDK()
        
        print("Umeng SDK Initialized")
    else:
        print("Not on Android, skipping Umeng SDK initialization.")

```

### 步骤说明

1.  **直接调用**: 因为 `Umeng` 是一个全局单例, 您可以直接调用其方法，例如 `Umeng.preInit(...)`。
2.  **预初始化**: `Umeng.preInit("您的appkey", "您的渠道")` 方法用于在主初始化之前设置必要的参数。
    *   `您的appkey`: 您在友盟后台申请的应用 AppKey。
    *   `您的渠道`: 您的应用分发渠道名称，例如 "coolapk", "googleplay" 等。
3.  **初始化**: `Umeng.initSDK()` 是完成 SDK 初始化的主要方法。

## 注意事项

-   此插件仅在导出到 Android 平台时生效。
-   请确保您已经在 Godot 的导出预设中配置了 Android 构建模板。
-   请将您的真实 AppKey 和渠道信息替换掉示例代码中的占位符。
