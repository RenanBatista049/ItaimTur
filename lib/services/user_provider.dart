import 'package:flutter/foundation.dart';

import '../models/user.dart';

/// Gerencia os dados do usuário atualmente autenticado.
///
/// Em um app real, este provider se conectaria a um serviço de autenticação
/// (Firebase Auth, backend próprio, etc). Aqui utilizamos um usuário mockado
/// fixo para fins de demonstração do template.
class UserProvider extends ChangeNotifier {
  AppUser _currentUser = const AppUser(
    id: 'u1',
    name: 'Renan Almeida',
    email: 'renan.almeida@email.com',
    avatarUrl: 'https://i.pravatar.cc/300?img=12',
  );

  AppUser get currentUser => _currentUser;

  void updateProfile({String? name, String? email, String? avatarUrl}) {
    _currentUser = _currentUser.copyWith(
      name: name,
      email: email,
      avatarUrl: avatarUrl,
    );
    notifyListeners();
  }
}
