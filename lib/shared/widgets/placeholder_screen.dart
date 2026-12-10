import 'package:flutter/material.dart';

import '../../core/l10n/l10n.dart';
import 'offline_banner.dart';
import 'state_views.dart';

/// Temporary tab body used until the feature's screen is built.
class PlaceholderScreen extends StatelessWidget {
  const PlaceholderScreen({
    super.key,
    required this.title,
    this.children = const [],
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Column(
        children: [
          const OfflineBanner(),
          ...children,
          Expanded(child: EmptyView(title: context.l10n.comingSoon)),
        ],
      ),
    );
  }
}
