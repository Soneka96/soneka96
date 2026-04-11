import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('pt')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'soneka96'**
  String get appTitle;

  /// No description provided for @navGitHub.
  ///
  /// In en, this message translates to:
  /// **'GitHub'**
  String get navGitHub;

  /// No description provided for @navPubDev.
  ///
  /// In en, this message translates to:
  /// **'pub.dev'**
  String get navPubDev;

  /// No description provided for @heroEyebrow.
  ///
  /// In en, this message translates to:
  /// **'soneka96.com'**
  String get heroEyebrow;

  /// No description provided for @heroTitle.
  ///
  /// In en, this message translates to:
  /// **'Small projects,\nbuilt with care'**
  String get heroTitle;

  /// No description provided for @heroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A personal space for side projects — Dart packages, Flutter apps, and whatever else I feel like building.'**
  String get heroSubtitle;

  /// No description provided for @heroButtonGitHub.
  ///
  /// In en, this message translates to:
  /// **'Soneka96'**
  String get heroButtonGitHub;

  /// No description provided for @heroButtonViewPackages.
  ///
  /// In en, this message translates to:
  /// **'View packages'**
  String get heroButtonViewPackages;

  /// No description provided for @sectionPackages.
  ///
  /// In en, this message translates to:
  /// **'Projects'**
  String get sectionPackages;

  /// No description provided for @footerBuiltBy.
  ///
  /// In en, this message translates to:
  /// **'Built by'**
  String get footerBuiltBy;

  /// No description provided for @backAllProjects.
  ///
  /// In en, this message translates to:
  /// **'← All projects'**
  String get backAllProjects;

  /// No description provided for @liveAt.
  ///
  /// In en, this message translates to:
  /// **'Live at'**
  String get liveAt;

  /// No description provided for @sectionHighlights.
  ///
  /// In en, this message translates to:
  /// **'Highlights'**
  String get sectionHighlights;

  /// No description provided for @sectionTechStack.
  ///
  /// In en, this message translates to:
  /// **'Tech stack'**
  String get sectionTechStack;

  /// No description provided for @sectionDeploymentPipeline.
  ///
  /// In en, this message translates to:
  /// **'Deployment pipeline'**
  String get sectionDeploymentPipeline;

  /// No description provided for @sectionInstallation.
  ///
  /// In en, this message translates to:
  /// **'Installation'**
  String get sectionInstallation;

  /// No description provided for @sectionRules.
  ///
  /// In en, this message translates to:
  /// **'Rules'**
  String get sectionRules;

  /// No description provided for @sectionConfiguringRules.
  ///
  /// In en, this message translates to:
  /// **'Configuring rules'**
  String get sectionConfiguringRules;

  /// No description provided for @sectionRuleDetails.
  ///
  /// In en, this message translates to:
  /// **'Rule details'**
  String get sectionRuleDetails;

  /// No description provided for @configuringRulesDescription.
  ///
  /// In en, this message translates to:
  /// **'You can disable individual rules in your analysis_options.yaml:'**
  String get configuringRulesDescription;

  /// No description provided for @buttonViewOnPubDev.
  ///
  /// In en, this message translates to:
  /// **'View on pub.dev'**
  String get buttonViewOnPubDev;

  /// No description provided for @buttonGitHub.
  ///
  /// In en, this message translates to:
  /// **'GitHub'**
  String get buttonGitHub;

  /// No description provided for @installStep1.
  ///
  /// In en, this message translates to:
  /// **'Add to pubspec.yaml'**
  String get installStep1;

  /// No description provided for @installStep2.
  ///
  /// In en, this message translates to:
  /// **'Enable in analysis_options.yaml'**
  String get installStep2;

  /// No description provided for @installStep3.
  ///
  /// In en, this message translates to:
  /// **'Install and restart IDE'**
  String get installStep3;

  /// No description provided for @installStep3Note.
  ///
  /// In en, this message translates to:
  /// **'Then restart your IDE or analysis server to activate the plugin.'**
  String get installStep3Note;

  /// No description provided for @tableColumnRule.
  ///
  /// In en, this message translates to:
  /// **'Rule'**
  String get tableColumnRule;

  /// No description provided for @tableColumnDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get tableColumnDescription;

  /// No description provided for @tableColumnStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get tableColumnStatus;

  /// No description provided for @tableColumnViolation.
  ///
  /// In en, this message translates to:
  /// **'Violation'**
  String get tableColumnViolation;

  /// No description provided for @tableColumnFixApplied.
  ///
  /// In en, this message translates to:
  /// **'Fix applied'**
  String get tableColumnFixApplied;

  /// No description provided for @statusAvailable.
  ///
  /// In en, this message translates to:
  /// **'available'**
  String get statusAvailable;

  /// No description provided for @errorNotFound.
  ///
  /// In en, this message translates to:
  /// **'Not found.'**
  String get errorNotFound;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong.'**
  String get errorGeneric;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
