import 'package:supabase_flutter/supabase_flutter.dart' as supabase;

import '../../index.dart';

abstract final class AuthUserModel {
  static AuthUser fromSupabaseUser(supabase.User user) {
    return AuthUser(
      id: user.id,
      email: user.email ?? '',
    );
  }
}