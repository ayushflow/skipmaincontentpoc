import 'package:go_router/go_router.dart';

import '../pages/home_page.dart';
import '../pages/payments_page.dart';
import '../pages/support_page.dart';
import '../pages/verify_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'home',
        pageBuilder: (context, state) {
          return NoTransitionPage(
            child: HomePage(currentLocation: state.uri.toString()),
          );
        },
      ),
      GoRoute(
        path: '/verify',
        name: 'verify',
        pageBuilder: (context, state) {
          return NoTransitionPage(
            child: VerifyPage(currentLocation: state.uri.toString()),
          );
        },
      ),
      GoRoute(
        path: '/payments',
        name: 'payments',
        pageBuilder: (context, state) {
          return NoTransitionPage(
            child: PaymentsPage(currentLocation: state.uri.toString()),
          );
        },
      ),
      GoRoute(
        path: '/support',
        name: 'support',
        pageBuilder: (context, state) {
          return NoTransitionPage(
            child: SupportPage(currentLocation: state.uri.toString()),
          );
        },
      ),
    ],
  );
}
