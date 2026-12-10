import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/about/ui/about_screen.dart';
import '../../features/account/ui/profile_screen.dart';
import '../../features/catalogue/ui/catalogue_screen.dart';
import '../../features/home/ui/home_screen.dart';
import '../../features/jobs/ui/jobs_screen.dart';
import 'app_shell.dart';
import 'not_found_screen.dart';
import 'routes.dart';

GoRouter buildRouter({String initialLocation = Routes.home}) {
  return GoRouter(
    initialLocation: initialLocation,
    errorBuilder: (_, _) => const NotFoundScreen(),
    routes: [
      GoRoute(path: '/', redirect: (_, _) => Routes.home),
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => AppShell(shell: shell),
        branches: [
          _branch(Routes.home, const HomeScreen()),
          _branch(Routes.companies, const CatalogueScreen()),
          _branch(Routes.jobs, const JobsScreen()),
          _branch(Routes.about, const AboutScreen()),
          _branch(Routes.profile, const ProfileScreen()),
        ],
      ),
    ],
  );
}

StatefulShellBranch _branch(String path, Widget screen) => StatefulShellBranch(
  routes: [GoRoute(path: path, builder: (_, _) => screen)],
);

final routerProvider = Provider<GoRouter>((ref) {
  final router = buildRouter();
  ref.onDispose(router.dispose);
  return router;
});
