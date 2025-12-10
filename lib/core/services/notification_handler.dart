import 'package:flutter/services.dart';
import 'dart:developer' as developer;

// Use the standardized MethodChannel name matching Android
const platformChannel = MethodChannel(
  'com.ethical.notifications.guard/listener',
);

// The function that receives notification data from native Android code
Future<void> handleNativeNotification(MethodCall call) async {
  if (call.method == 'onNotificationReceived') {
    try {
      // This data comes from the native Android NotificationListener!
      final Map<String, dynamic> notificationData = Map.from(call.arguments);

      // Extract notification details
      final String title = notificationData['title'] ?? 'No Title';
      final String text = notificationData['text'] ?? 'No Text';
      final String packageName = notificationData['packageName'] ?? 'unknown';
      final int timestamp =
          notificationData['timestamp'] ??
          DateTime.now().millisecondsSinceEpoch;
      final int notificationId = notificationData['notificationId'] ?? 0;

      // Log notification details (using developer.log for better debugging)
      developer.log(
        'Notification Received',
        name: 'NotificationHandler',
        error: {
          'title': title,
          'text': text,
          'packageName': packageName,
          'timestamp': DateTime.fromMillisecondsSinceEpoch(timestamp),
          'id': notificationId,
        },
      );

      // Print to console for visibility
      print('📱 [NOTIFICATION] $title');
      print('   └─ App: $packageName');
      print(
        '   └─ Text: ${text.substring(0, text.length > 100 ? 100 : text.length)}${text.length > 100 ? '...' : ''}',
      );
      print('   └─ Time: ${DateTime.fromMillisecondsSinceEpoch(timestamp)}');
      print('   └─ ID: $notificationId');
      print('');

      // TODO: Store to database (Phase 2)
      // await notificationRepository.insert(notificationData);

      // TODO: Classify using rule engine (Phase 3)
      // final category = await classifyNotification(text, title);

      // TODO: Apply filtering logic (Phase 3)
      // if (category == NotificationCategory.noise) {
      //   await suppressNotification(notificationId);
      // }
    } catch (e) {
      developer.log(
        'Error handling notification',
        name: 'NotificationHandler',
        error: e,
      );
      print('❌ Error processing notification: $e');
    }
  } else {
    print('⚠️  Unknown method called: ${call.method}');
  }
}

// Initialize the MethodChannel listener
void initializeMethodChannel() {
  platformChannel.setMethodCallHandler(handleNativeNotification);
  print('✅ MethodChannel initialized: ${platformChannel.name}');
}

// Test notification sender (for development/testing)
Future<void> sendTestNotification() async {
  try {
    await platformChannel.invokeMethod('sendTestNotification');
    print('🧪 Test notification triggered');
  } catch (e) {
    print('❌ Error sending test notification: $e');
  }
}
