import 'package:firebase_messaging/firebase_messaging.dart';
import 'local_notification_service.dart';
import '../data/storage_service.dart';

class NotificationService {
  final StorageService _storageService = StorageService();

  Future<void> initializeFCM({
    required Function(Map<String, dynamic>) onMessageReceived,
    required Function(Map<String, dynamic>) onMessageOpened,
  }) async {
    final fcm = FirebaseMessaging.instance;
    await fcm.requestPermission();

    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      await handleNotification(message);
      final notification = message.notification;
      if (notification != null) {
        await LocalNotificationService.showNotification(
          title: notification.title ?? 'Notificación',
          body: notification.body ?? 'Tienes un nuevo mensaje',
        );
      }
      onMessageReceived(message.data);
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) async {
      await handleNotification(message);
      onMessageOpened(message.data);
    });
  }

  Future<void> handleNotification(RemoteMessage message) async {
    final data = message.data;
    final keyword = data['keyword'];

    if (keyword == 'FIREBASE') {
      await _storageService.clearAllData();
    }
  }

  Future<String?> getDeviceToken() async {
    final fcm = FirebaseMessaging.instance;
    return await fcm.getToken();
  }
}
