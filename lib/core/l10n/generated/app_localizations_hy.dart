// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Armenian (`hy`).
class AppLocalizationsHy extends AppLocalizations {
  AppLocalizationsHy([String locale = 'hy']) : super(locale);

  @override
  String get appTitle => 'B Platform';

  @override
  String get tabHome => 'Գլխավոր';

  @override
  String get tabCompanies => 'Ընկերություններ';

  @override
  String get tabJobs => 'Աշխատանք';

  @override
  String get tabAbout => 'Մեր մասին';

  @override
  String get tabProfile => 'Պրոֆիլ';

  @override
  String get loading => 'Բեռնվում է…';

  @override
  String get emptyTitle => 'Այստեղ դեռ ոչինչ չկա';

  @override
  String get errorTitle => 'Ինչ-որ բան սխալ ընթացավ';

  @override
  String get errorNetwork => 'Սերվերի հետ կապ չկա։ Ստուգեք ինտերնետ կապը։';

  @override
  String get errorTimeout => 'Սերվերը չափազանց երկար չպատասխանեց։';

  @override
  String get errorNotFound => 'Այս էջը չգտնվեց։';

  @override
  String get errorUnauthorized => 'Խնդրում ենք կրկին մուտք գործել։';

  @override
  String get errorForbidden => 'Դուք մուտքի իրավունք չունեք։';

  @override
  String get errorRateLimited => 'Չափազանց շատ հարցումներ։ Փորձեք մի փոքր ուշ։';

  @override
  String get errorServer => 'Սերվերում խնդիր առաջացավ։ Փորձեք կրկին։';

  @override
  String get retry => 'Կրկին փորձել';

  @override
  String get offlineBanner =>
      'Դուք օֆլայն եք։ Ցուցադրվում է պահված բովանդակությունը։';

  @override
  String get notFoundRouteTitle => 'Էջը չգտնվեց';

  @override
  String get goHome => 'Գլխավոր էջ';

  @override
  String get language => 'Լեզու';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArmenian => 'Հայերեն';

  @override
  String get languageRussian => 'Русский';

  @override
  String get comingSoon => 'Շուտով';

  @override
  String get updateRequiredTitle => 'Անհրաժեշտ է թարմացում';

  @override
  String get updateRequiredBody =>
      'Հավելվածի այս տարբերակն այլևս չի աջակցվում։ Թարմացրեք այն Google Play-ից։';

  @override
  String get imagePlaceholderLabel => 'Նկար';
}
