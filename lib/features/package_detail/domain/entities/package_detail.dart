import 'package:equatable/equatable.dart';
import 'lint_rule.dart';

class PackageDetail extends Equatable {
  final String id;
  final String name;
  final String version;
  final String description;
  final String pubDevUrl;
  final String githubUrl;
  final List<LintRule> rules;

  const PackageDetail({
    required this.id,
    required this.name,
    required this.version,
    required this.description,
    required this.pubDevUrl,
    required this.githubUrl,
    required this.rules,
  });

  @override
  List<Object?> get props => [id, name, version, description, pubDevUrl, githubUrl, rules];
}
