import 'package:go_router/go_router.dart';
// Importando a LoginScreen do lugar certo
import 'login_screen.dart';
// Importando a RegisterScreen (corrigindo o caminho duplicado)
import 'register_screen.dart';

final router = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterScreen(),
    ),
  ],
);
