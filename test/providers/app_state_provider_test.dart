import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:waste_classifier_flutter/providers/app_state_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('AppStateProvider', () {
    late AppStateProvider appStateProvider;

    setUp(() {
      appStateProvider = AppStateProvider();
    });

    test('initial authentication state is false', () {
      expect(appStateProvider.isAuthenticated, false);
    });

    test('stale authentication data is cleared when user is not logged in', () async {
      // Simulate a stale authentication state
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('app_is_authenticated', true);

      // Initialize the authentication state
      await appStateProvider.initializeAuthenticationState();

      // Expect that the authentication state is false
      expect(appStateProvider.isAuthenticated, false);
    });
  });
}
