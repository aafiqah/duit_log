abstract final class AppRoutes {
  // Authentication
  static const splash = '/splash';
  static const login = '/login';
  static const register = '/register';
  static const forgotPassword = '/forgot-password';

  // Main navigation
  static const home = '/home';
  static const transactions = '/transactions';
  static const budget = '/budget';
  static const profile = '/profile';

  // Nested routes
  static const transactionDetail = 'detail/:id';
  static const addTransaction = 'add';
  static const editTransaction = 'edit/:id';
}
