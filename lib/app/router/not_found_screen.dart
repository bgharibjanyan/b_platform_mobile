import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/l10n/l10n.dart';
import '../../shared/widgets/state_views.dart';
import 'routes.dart';

class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Expanded(
            child: EmptyView(
              title: l10n.notFoundRouteTitle,
              icon: Icons.link_off,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 48),
            child: FilledButton(
              onPressed: () => context.go(Routes.home),
              child: Text(l10n.goHome),
            ),
          ),
        ],
      ),
    );
  }
}
