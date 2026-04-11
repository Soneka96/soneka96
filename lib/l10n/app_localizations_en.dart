// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'soneka96';

  @override
  String get navGitHub => 'GitHub';

  @override
  String get navPubDev => 'pub.dev';

  @override
  String get heroEyebrow => 'soneka96.com';

  @override
  String get heroTitle => 'Small projects,\nbuilt with care';

  @override
  String get heroSubtitle =>
      'A personal space for side projects — Dart packages, Flutter apps, and whatever else I feel like building.';

  @override
  String get heroButtonGitHub => 'Soneka96';

  @override
  String get heroButtonViewPackages => 'View packages';

  @override
  String get sectionPackages => 'Projects';

  @override
  String get footerBuiltBy => 'Built by';

  @override
  String get backAllProjects => '← All projects';

  @override
  String get liveAt => 'Live at';

  @override
  String get sectionHighlights => 'Highlights';

  @override
  String get sectionTechStack => 'Tech stack';

  @override
  String get sectionDeploymentPipeline => 'Deployment pipeline';

  @override
  String get sectionInstallation => 'Installation';

  @override
  String get sectionRules => 'Rules';

  @override
  String get sectionConfiguringRules => 'Configuring rules';

  @override
  String get sectionRuleDetails => 'Rule details';

  @override
  String get configuringRulesDescription =>
      'You can disable individual rules in your analysis_options.yaml:';

  @override
  String get buttonViewOnPubDev => 'View on pub.dev';

  @override
  String get buttonGitHub => 'GitHub';

  @override
  String get installStep1 => 'Add to pubspec.yaml';

  @override
  String get installStep2 => 'Enable in analysis_options.yaml';

  @override
  String get installStep3 => 'Install and restart IDE';

  @override
  String get installStep3Note =>
      'Then restart your IDE or analysis server to activate the plugin.';

  @override
  String get tableColumnRule => 'Rule';

  @override
  String get tableColumnDescription => 'Description';

  @override
  String get tableColumnStatus => 'Status';

  @override
  String get tableColumnViolation => 'Violation';

  @override
  String get tableColumnFixApplied => 'Fix applied';

  @override
  String get statusAvailable => 'available';

  @override
  String get errorNotFound => 'Not found.';

  @override
  String get errorGeneric => 'Something went wrong.';
}
