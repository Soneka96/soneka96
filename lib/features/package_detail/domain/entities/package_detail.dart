import 'package:equatable/equatable.dart';
import 'lint_rule.dart';

class PackageDetail extends Equatable {
  final String id;
  final String name;
  final String version;
  final String description;
  final String? pubDevUrl;
  final String githubUrl;
  final List<LintRule> rules;
  final List<String> highlights;
  final List<String> techStack;

  const PackageDetail({
    required this.id,
    required this.name,
    required this.version,
    required this.description,
    this.pubDevUrl,
    required this.githubUrl,
    this.rules = const [],
    this.highlights = const [],
    this.techStack = const [],
  });

  bool get isProject => rules.isEmpty;

  @override
  List<Object?> get props => [id, name, version, description, pubDevUrl, githubUrl, rules, highlights, techStack];
}
