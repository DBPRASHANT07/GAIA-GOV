import 'package:flutter/material.dart';
import 'package:gaia_gov/features/authentication/views/screens/login.dart';
import 'package:gaia_gov/features/authentication/views/screens/sign_up.dart';
import 'package:gaia_gov/features/homepage/views/screens/homepage.dart';
import 'package:gaia_gov/features/splash_screen.dart';
import 'package:gaia_gov/features/un_section/views/screen/un_section.dart';
import 'package:gaia_gov/utils/routes/route_constant.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static Page _buildTransitionPage(
    BuildContext context,
    GoRouterState state,
    Widget child,
  ) {
    return CustomTransitionPage(
      key: state.pageKey,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
    );
  }

  static GoRouter router = GoRouter(
    routes: [
      GoRoute(
        name: RouteConstants.initial,
        path: AppRoutes.initial,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, SplaceScreen()),
      ),
      GoRoute(
        name: RouteConstants.login,
        path: AppRoutes.login,
        pageBuilder:
            (context, state) => _buildTransitionPage(context, state, Login()),
      ),
      GoRoute(
        name: RouteConstants.signUp,
        path: AppRoutes.signUp,
        pageBuilder:
            (context, state) => _buildTransitionPage(context, state, SignUp()),
      ),
      GoRoute(
        name: RouteConstants.home,
        path: AppRoutes.home,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, Homepage()),
      ),
      GoRoute(
        name: RouteConstants.unSection,
        path: AppRoutes.unSection,
        pageBuilder:
            (context, state) =>
                _buildTransitionPage(context, state, UnSection()),
      ),
    ],
  );
}
