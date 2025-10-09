// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'translations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class TranslationsEn extends Translations {
  TranslationsEn([String locale = 'en']) : super(locale);

  @override
  String get home => 'Home';

  @override
  String get retry => 'Retry';

  @override
  String get errorMessage => 'OOPS! Something went wrong';

  @override
  String get accessDeniedMessage =>
      'Access Denied, You have insufficient privileges';

  @override
  String get unauthenticatedMessage => 'Session is Expired!';

  @override
  String get connectionTimeOut => 'Connection Time Out!';

  @override
  String get noInternetConnection => 'No internet connection';

  @override
  String get email => 'Email:';

  @override
  String get userDetails => 'User Details';

  @override
  String get logs => 'Logs';

  @override
  String get sorryNoLogsFound => 'Sorry No Logs Found';
}
