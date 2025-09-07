@tool
extends EditorPlugin

## 远程依赖
## 下面各SDK根据宿主App是否使用相关业务按需引入。
## 友盟统计SDK
const dependencies = [
    # 对齐 AndroidX，避免 1.0.0 带来的 namespace 告警
    "androidx.vectordrawable:vectordrawable:1.2.0",
    "androidx.vectordrawable:vectordrawable-animated:1.2.0",
	
	# 友盟基础组件库（所有友盟业务SDK都依赖基础组件库

    # 友盟基础组件（必选）
    "com.umeng.umsdk:common:9.8.6",
    "com.umeng.umsdk:asms:1.8.7.2",
	
	# # 高级运营分析功能依赖库，使用U-App卸载分析、开启反作弊能力请务必集成。
	# # common需搭配v9.6.3及以上版本，asms需搭配v1.7.0及以上版本。需更新隐私声明。
	# "com.umeng.umsdk:uyumao:1.1.4", 
]


## maven 仓库
const maven_repos = [

	"https://repo1.maven.org/maven2",

]

var export_plugin: AndroidExportPlugin

func _enter_tree():
	export_plugin = AndroidExportPlugin.new()
	add_export_plugin(export_plugin)
	add_autoload_singleton('Umeng', "res://addons/umeng/Umeng.gd")


func _exit_tree():
	# Clean-up of the plugin goes here.
	remove_export_plugin(export_plugin)
	export_plugin = null
	remove_autoload_singleton('Umeng')

class AndroidExportPlugin extends EditorExportPlugin:
	var _plugin_name = "Umeng"
	# gradle_build/gradle_build_directory
	func _export_begin(features: PackedStringArray, is_debug: bool, path: String, flags: int) -> void:
		var file_path = "res://addons/umeng/Java/"
		var list = DirAccess.get_files_at(file_path)
		var build_directory = "%s/build/src/com/godot/game/" % get_export_preset().get_or_env("gradle_build/gradle_build_directory", "res://android/")
		for file_name in list:
			DirAccess.copy_absolute(file_path + file_name, build_directory + file_name)
	
	func _get_name():
		return _plugin_name
	
	func _supports_platform(platform):
		if platform is EditorExportPlatformAndroid:
			return true
		return false
	
	func _get_android_dependencies(platform: EditorExportPlatform, debug: bool) -> PackedStringArray:
		return PackedStringArray(dependencies)

	func _get_android_dependencies_maven_repos(platform: EditorExportPlatform, debug: bool) -> PackedStringArray:
		return PackedStringArray(maven_repos)
