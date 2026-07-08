import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:travelgo/data/local_db/hive_service.dart';

class AuthNotifier extends Notifier<String?> {
  @override
  String? build() {
    return HiveService.getRole();
  }

  Future<void> login(String role) async {
    await HiveService.saveRole(role);
    state = role;
  }

  Future<void> logout() async {
    await HiveService.clearRole();
    state = null;
  }
}

final authProvider = NotifierProvider<AuthNotifier, String?>(() {
  return AuthNotifier();
});
