import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../features/notices/presentation/screens/notices_screen.dart';

part 'router.g.dart';

/// One screen, so one route. A provider so it is created once and disposed.
@Riverpod(keepAlive: true)
GoRouter router(Ref ref) {
  final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => const NoticesScreen()),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
}
