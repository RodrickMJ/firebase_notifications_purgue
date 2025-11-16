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
      'nombre_completo': 'Manuel Alejandro',
      'email': 'pruebas@gmail.comn',
      'telefono': '+52 961 2520447',
      'direccion': 'Chiapa de Corzo, Chiapas, México',
      'fecha_nacimiento': '01/11/2004',
      'curp': 'PATL840312HCHLSR09',
      'rfc': 'PATL840312ABC',
      'password_hash': 'a4f5d9c8e2b1f4a7d6c9e8b2a1f5d4c3',
      'token_sesion': 'affafsafafasfsafafasfasfafafaf3312312',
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