import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/l10n/app_locale.dart';
import '../../core/l10n/l10n.dart';
import '../../core/l10n/locale_controller.dart';

/// Radio list that switches the UI language live.
class LanguagePicker extends ConsumerWidget {
  const LanguagePicker({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final current = ref.watch(localeControllerProvider);
    final labels = {
      AppLocale.hy: l10n.languageArmenian,
      AppLocale.ru: l10n.languageRussian,
      AppLocale.en: l10n.languageEnglish,
    };
    return RadioGroup<AppLocale>(
      groupValue: current,
      onChanged: (value) {
        if (value != null) {
          ref.read(localeControllerProvider.notifier).select(value);
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            title: Text(
              l10n.language,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          for (final locale in AppLocale.values)
            RadioListTile<AppLocale>(
              value: locale,
              title: Text(labels[locale]!),
            ),
        ],
      ),
    );
  }
}
