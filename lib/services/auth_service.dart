import '../models/user.dart';

class AuthService {
  Future<AppUser> signIn({required String name, required String email}) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return AppUser(name: name.trim(), email: email.trim());
  }
}
