// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'B Platform';

  @override
  String get tabHome => 'Главная';

  @override
  String get tabCompanies => 'Компании';

  @override
  String get tabJobs => 'Вакансии';

  @override
  String get tabAbout => 'О нас';

  @override
  String get tabProfile => 'Профиль';

  @override
  String get loading => 'Загрузка…';

  @override
  String get emptyTitle => 'Здесь пока ничего нет';

  @override
  String get errorTitle => 'Что-то пошло не так';

  @override
  String get errorNetwork => 'Нет связи с сервером. Проверьте подключение.';

  @override
  String get errorTimeout => 'Сервер слишком долго не отвечает.';

  @override
  String get errorNotFound => 'Страница не найдена.';

  @override
  String get errorUnauthorized => 'Пожалуйста, войдите снова.';

  @override
  String get errorForbidden => 'У вас нет доступа.';

  @override
  String get errorRateLimited =>
      'Слишком много запросов. Попробуйте чуть позже.';

  @override
  String get errorServer => 'Ошибка на сервере. Попробуйте ещё раз.';

  @override
  String get retry => 'Повторить';

  @override
  String get offlineBanner => 'Нет подключения. Показан сохранённый контент.';

  @override
  String get notFoundRouteTitle => 'Страница не найдена';

  @override
  String get goHome => 'На главную';

  @override
  String get language => 'Язык';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArmenian => 'Հայերեն';

  @override
  String get languageRussian => 'Русский';

  @override
  String get comingSoon => 'Скоро';

  @override
  String get updateRequiredTitle => 'Требуется обновление';

  @override
  String get updateRequiredBody =>
      'Эта версия приложения больше не поддерживается. Обновите её в Google Play.';

  @override
  String get imagePlaceholderLabel => 'Изображение';
}
