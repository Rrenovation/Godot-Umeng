extends Node

var android_runtime = null


var activity: JavaObject = null
var context: JavaObject = null

var umeng_application: JavaObject = null


func preInit(appkey: String, channel: String) -> void:
	android_runtime = Engine.get_singleton("AndroidRuntime")
	if android_runtime:
		activity = android_runtime.getActivity()
		context = activity.getApplicationContext()

		var UmengApplication = JavaClassWrapper.wrap('com.godot.game.UmengApplication')
		umeng_application = UmengApplication.call('<init>', activity, context, appkey, channel)
		
		##TODO 需调用 Umeng SDK 的 preInit
		# 初始化组件化基础库, 所有友盟业务SDK都必须调用此初始化接口。
		# UMConfigure.init(context, "59892f08310c9307b60023d0", "Umeng", UMConfigure.DEVICE_TYPE_PHONE, "");
func initSDK():
	if is_instance_valid(umeng_application):
		umeng_application.initSDK()