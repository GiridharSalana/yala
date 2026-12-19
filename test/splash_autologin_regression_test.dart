import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:yala/models/router.dart' as app_router;
import 'package:yala/screens/login_screen.dart';
import 'package:yala/screens/splash_screen.dart';
import 'package:yala/services/secure_storage_service.dart';
import 'package:yala/state/app_state.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('saved router => splash must NOT fall through to login screen', (
    tester,
  ) async {
    FlutterSecureStorage.setMockInitialValues({});
    SharedPreferences.setMockInitialValues({});
    final storage = SecureStorageService();
    final router = app_router.Router(
      id: 'r1',
      ipAddress: '192.168.1.1',
      username: 'root',
      password: 'pw',
      useHttps: false,
    );
    await storage.saveRouters([router]);
    await storage.saveSelectedRouterId(router.id);

    await tester.pumpWidget(const MaterialApp(home: SplashScreen()));
    for (var i = 0; i < 40; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pump(const Duration(milliseconds: 100));
    }
    final appState = AppState.instance;
    // ignore: avoid_print
    print(
      'routers=${appState.routers.length} selected=${appState.selectedRouter?.id} '
      'err=${appState.errorMessage}',
    );
    expect(find.byType(LoginScreen), findsNothing);
  });
}
