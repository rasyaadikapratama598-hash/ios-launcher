package com.example.ios_launcher
import android.content.Intent
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val channel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "ios_launcher/notif")
        NotifListener.channel = channel
        channel.setMethodCallHandler { call, result ->
            if (call.method == "openNotifSettings") {
                startActivity(Intent("android.settings.ACTION_NOTIFICATION_LISTENER_SETTINGS"))
                result.success(true)
            }
            if (call.method == "replyNotif") {
                val text = call.argument<String>("text") ?: ""
                NotifListenerHolder.reply(text)
                result.success(true)
            }
        }
    }
}
