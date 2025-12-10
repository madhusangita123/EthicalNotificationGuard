package com.ethical.notifications.guard

import android.app.Notification
import android.content.Intent
import android.os.Build
import android.service.notification.NotificationListenerService
import android.service.notification.StatusBarNotification
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.dart.DartExecutor
import io.flutter.plugin.common.MethodChannel
import android.util.Log

class NotificationListener : NotificationListenerService() {

    companion object {
        private const val CHANNEL_NAME = "com.ethical.notifications.guard/listener"
        private const val TAG = "NotificationListener"
    }

    private var methodChannel: MethodChannel? = null
    private var flutterEngine: FlutterEngine? = null

    override fun onCreate() {
        super.onCreate()
        Log.d(TAG, "NotificationListener service created")
        initializeFlutterEngine()
    }

    private fun initializeFlutterEngine() {
        try {
            // Create a FlutterEngine for background communication
            flutterEngine = FlutterEngine(applicationContext)
            
            // Start executing Dart code
            flutterEngine?.dartExecutor?.executeDartEntrypoint(
                DartExecutor.DartEntrypoint.createDefault()
            )

            // Setup MethodChannel
            methodChannel = MethodChannel(
                flutterEngine!!.dartExecutor.binaryMessenger,
                CHANNEL_NAME
            )
            
            // Set method call handler for incoming calls from Flutter
            methodChannel?.setMethodCallHandler { call, result ->
                when (call.method) {
                    "sendTestNotification" -> {
                        sendTestNotification()
                        result.success("Test notification sent")
                    }
                    else -> result.notImplemented()
                }
            }
            
            Log.d(TAG, "Flutter engine and MethodChannel initialized")
        } catch (e: Exception) {
            Log.e(TAG, "Error initializing Flutter engine: ${e.message}")
        }
    }

    override fun onNotificationPosted(sbn: StatusBarNotification) {
        try {
            val notification = sbn.notification
            val extras = notification.extras

            // Extract notification data
            val title = extras.getCharSequence(Notification.EXTRA_TITLE)?.toString() ?: ""
            val text = extras.getCharSequence(Notification.EXTRA_TEXT)?.toString() ?: ""
            val subText = extras.getCharSequence(Notification.EXTRA_SUB_TEXT)?.toString() ?: ""
            val bigText = extras.getCharSequence(Notification.EXTRA_BIG_TEXT)?.toString() ?: ""
            val packageName = sbn.packageName
            val timestamp = sbn.postTime
            val notificationId = sbn.id

            // Combine text fields for full content
            val fullText = when {
                bigText.isNotEmpty() -> bigText
                text.isNotEmpty() -> text
                else -> subText
            }

            // Prepare data to send to Flutter
            val notificationData = mapOf<String, Any>(
                "title" to title,
                "text" to fullText,
                "packageName" to packageName,
                "timestamp" to timestamp,
                "notificationId" to notificationId
            ).toMutableMap()

            Log.d(TAG, "Notification captured: $title from $packageName")

            // Send to Flutter via MethodChannel
            sendToFlutter(notificationData)

        } catch (e: Exception) {
            Log.e(TAG, "Error processing notification: ${e.message}")
        }
    }

    override fun onNotificationRemoved(sbn: StatusBarNotification) {
        Log.d(TAG, "Notification removed: ${sbn.packageName}")
    }

    private fun sendTestNotification() {
        try {
            // Create a test notification data map
            val testNotificationData = mapOf<String, Any>(
                "title" to "Test Alert",
                "text" to "If you see this in the console, notification capture is working!",
                "packageName" to "com.ethical.notifications.guard",
                "timestamp" to System.currentTimeMillis(),
                "notificationId" to 9999 // Special ID for test notifications
            ).toMutableMap()

            Log.d(TAG, "Test notification created")
            
            // Send to Flutter via MethodChannel (same path as real notifications)
            sendToFlutter(testNotificationData)
        } catch (e: Exception) {
            Log.e(TAG, "Error sending test notification: ${e.message}")
        }
    }

    private fun sendToFlutter(data: Map<String, Any>) {
        try {
            methodChannel?.invokeMethod("onNotificationReceived", data)
            Log.d(TAG, "Data sent to Flutter successfully")
        } catch (e: Exception) {
            Log.e(TAG, "Error sending to Flutter: ${e.message}")
        }
    }

    override fun onDestroy() {
        super.onDestroy()
        flutterEngine?.destroy()
        Log.d(TAG, "NotificationListener service destroyed")
    }

    override fun onListenerConnected() {
        super.onListenerConnected()
        Log.d(TAG, "Notification listener connected")
    }

    override fun onListenerDisconnected() {
        super.onListenerDisconnected()
        Log.d(TAG, "Notification listener disconnected")
    }
}
