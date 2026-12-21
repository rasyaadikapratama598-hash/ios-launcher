package com.example.ios_launcher
import android.app.Notification
import android.app.RemoteInput
import android.content.Intent
import android.os.Bundle
import android.service.notification.NotificationListenerService
import android.service.notification.StatusBarNotification
import io.flutter.plugin.common.MethodChannel

object NotifListenerHolder { var listener: NotifListener? = null; fun reply(text: String) { listener?.replyToLast(text) } }

class NotifListener : NotificationListenerService() {
    companion object { var channel: MethodChannel? = null; var lastSbn: StatusBarNotification? = null; var lastAction: Notification.Action? = null }
    override fun onListenerConnected() { super.onListenerConnected(); NotifListenerHolder.listener = this }
    override fun onNotificationPosted(sbn: StatusBarNotification) {
        val notif = sbn.notification
        val title = notif.extras.getString("android.title") ?: ""
        val text = notif.extras.getCharSequence("android.text")?.toString() ?: ""
        var canReply = false
        for (action in notif.actions ?: emptyArray()) {
            if (action.remoteInputs != null && action.remoteInputs.isNotEmpty()) { canReply = true; lastAction = action; lastSbn = sbn; break }
        }
        val appName = when(sbn.packageName) { "com.whatsapp" -> "WhatsApp"; "com.instagram.android" -> "Instagram"; "com.google.android.youtube" -> "YouTube"; else -> sbn.packageName }
        channel?.invokeMethod("onNotif", mapOf("key" to sbn.key, "app" to appName, "title" to title, "msg" to text, "canReply" to canReply, "time" to "Baru"))
    }
    fun replyToLast(text: String) {
        val action = lastAction ?: return; val sbn = lastSbn ?: return; val remoteInputs = action.remoteInputs ?: return
        val intent = Intent(); val bundle = Bundle(); bundle.putCharSequence(remoteInputs[0].resultKey, text)
        RemoteInput.addResultsToIntent(remoteInputs, intent, bundle)
        try { action.actionIntent.send(applicationContext, 0, intent); cancelNotification(sbn.key) } catch (e: Exception) { e.printStackTrace() }
    }
}
