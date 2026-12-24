import 'package:go_router/go_router.dart';

import '../core/widgets/coming_soon_screen.dart';
import '../features/home/view/home_screen.dart';
import '../features/intro/view/intro_screen.dart';
import 'main_shell.dart';

abstract final class AppRoutes {
  static const intro = '/';

  // 하단 탭
  static const home = '/home';
  static const calendar = '/calendar';
  static const play = '/play';
  static const settings = '/settings';

  // 칭찬하기 (홈 탭 안)
  static const praise = '/home/praise';
}

GoRouter createRouter() {
  return GoRouter(
    initialLocation: AppRoutes.intro,
    routes: [
      GoRoute(
        path: AppRoutes.intro,
        builder: (context, state) => const IntroScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            MainShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                builder: (context, state) => const HomeScreen(),
                routes: [
                  GoRoute(
                    path: 'praise',
                    builder: (context, state) =>
                        const ComingSoonScreen(title: '칭찬하기'),
                  ),
                ],
              ),
            ],
          ),
          _comingSoonTab(AppRoutes.calendar, '달력'),
          _comingSoonTab(AppRoutes.play, '재생'),
          _comingSoonTab(AppRoutes.settings, '설정'),
        ],
      ),
    ],
  );
}

// 준비 중 탭
StatefulShellBranch _comingSoonTab(String path, String title) {
  return StatefulShellBranch(
    routes: [
      GoRoute(
        path: path,
        builder: (context, state) => ComingSoonScreen(title: title),
      ),
    ],
  );
}
