// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'soneka96';

  @override
  String get navGitHub => 'GitHub';

  @override
  String get navPubDev => 'pub.dev';

  @override
  String get heroEyebrow => 'soneka96.com';

  @override
  String get heroTitle => 'Projetos pessoais,\nfeitos com cuidado';

  @override
  String get heroSubtitle =>
      'Um espaço pessoal para projetos paralelos — pacotes Dart, apps Flutter, e tudo o que me apetecer construir.';

  @override
  String get heroButtonGitHub => 'Soneka96';

  @override
  String get heroButtonViewPackages => 'Ver pacotes';

  @override
  String get sectionPackages => 'Projetos';

  @override
  String get footerBuiltBy => 'Feito por';

  @override
  String get backAllProjects => '← Todos os projetos';

  @override
  String get liveAt => 'Disponível em';

  @override
  String get sectionHighlights => 'Destaques';

  @override
  String get sectionTechStack => 'Stack técnica';

  @override
  String get sectionDeploymentPipeline => 'Pipeline de deployment';

  @override
  String get sectionInstallation => 'Instalação';

  @override
  String get sectionRules => 'Regras';

  @override
  String get sectionConfiguringRules => 'Configurar regras';

  @override
  String get sectionRuleDetails => 'Detalhes das regras';

  @override
  String get configuringRulesDescription =>
      'Podes desativar regras individuais no teu analysis_options.yaml:';

  @override
  String get buttonViewOnPubDev => 'Ver no pub.dev';

  @override
  String get buttonGitHub => 'GitHub';

  @override
  String get installStep1 => 'Adicionar ao pubspec.yaml';

  @override
  String get installStep2 => 'Ativar no analysis_options.yaml';

  @override
  String get installStep3 => 'Instalar e reiniciar o IDE';

  @override
  String get installStep3Note =>
      'Reinicia o IDE ou o servidor de análise para ativar o plugin.';

  @override
  String get tableColumnRule => 'Regra';

  @override
  String get tableColumnDescription => 'Descrição';

  @override
  String get tableColumnStatus => 'Estado';

  @override
  String get tableColumnViolation => 'Violação';

  @override
  String get tableColumnFixApplied => 'Correção aplicada';

  @override
  String get statusAvailable => 'disponível';

  @override
  String get errorNotFound => 'Não encontrado.';

  @override
  String get errorGeneric => 'Algo correu mal.';
}
