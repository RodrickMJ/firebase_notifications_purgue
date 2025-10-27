import '../../../core/notifications/notification_service.dart';
import '../../../core/data/storage_service.dart';

class HomeViewModel {
  final NotificationService _notificationService = NotificationService();
  final StorageService _storageService = StorageService();

  Future<void> initializeFCM({
    required Function(Map<String, dynamic>) onMessageReceived,
    required Function(Map<String, dynamic>) onMessageOpened,
  }) async {
    await _notificationService.initializeFCM(
      onMessageReceived: onMessageReceived,
      onMessageOpened: onMessageOpened,
    );
  }

  Future<Map<String, String>> loadData() async {
    return await _storageService.getAllData();
  }

  Future<void> saveDummyData() async {
    final dummyData = {
      'nombre_completo': 'Rodrigo Lopez Gomez',
      'email': 'musashi@samurai.jp',
      'telefono': '+52 967 1393797',
      'direccion': 'Colonia San Juan de Dios, San Cristóbal',
      'fecha_nacimiento': '27/10/2001',
      'curp': 'MUMS840312HCHLSR09',
      'rfc': 'MUMS840312ABC',
      'password_hash': 'a3f5d9c8e2b1f4a7d6c9e8b2a1f5d4c3',
      'token_sesion': 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9',
    };

    await _storageService.saveMultipleData(dummyData);
  }

  Future<void> printFCMToken() async {
    final token = await _notificationService.getDeviceToken();
    print('========================================');
    print('FCM TOKEN DEL DISPOSITIVO:');
    print(token);
    print('========================================');
  }
}