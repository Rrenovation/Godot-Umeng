package com.godot.game;

import org.godotengine.godot.variant.Callable;

import android.app.Activity;
import android.app.Application;
import android.content.Context;

// import com.umeng.cconfig.RemoteConfigSettings;
// import com.umeng.cconfig.UMRemoteConfig;
// import com.umeng.cconfig.listener.OnConfigStatusChangedListener;
import com.umeng.commonsdk.UMConfigure;

public class UmengApplication {

    private Activity mActivity;
    private Context mContext;
    private String mAppkey;
    private String mChannel;

    public UmengApplication(Activity activity, Context context, String appkey, String channel) {
        this.mActivity = activity;
        this.mContext = context;
        this.mAppkey = appkey;
        this.mChannel = channel;

        mActivity.runOnUiThread(() -> {
            // 打开调试log
            UMConfigure.setLogEnabled(true);

            // 设置组件化初始化参数
            UMConfigure.preInit(mContext, mAppkey, mChannel);


        });
    }

    public void initSDK() {
        // 初始化组件化基础库, 所有友盟业务SDK都必须调用此初始化接口。
        UMConfigure.init(mContext, mAppkey, mChannel, UMConfigure.DEVICE_TYPE_PHONE, null);
    }

}
