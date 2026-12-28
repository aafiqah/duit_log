abstract final class AuthRoutes {
  static const splash = '/';
  static const auth = '/auth_onboard';
  static const register = 'register-account';
  static const forgotPassword = 'forgot-password';
  static const resetPassword = '/reset-password';
}

abstract final class HomeRoutes {
  static const home = '/home';
  static const addBill = 'add-bill';
}

abstract final class TransactionRoutes {
  static const transactions = '/transactions';
}

abstract final class BudgetRoutes {
  static const budget = '/budget';
}

abstract final class ProfileRoutes {
  static const profile = '/profile';
}
