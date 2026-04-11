import '../../domain/entities/package_detail.dart';
import 'lint_rule_model.dart';

class PackageDetailModel extends PackageDetail {
  const PackageDetailModel({
    required super.id,
    required super.name,
    required super.version,
    required super.description,
    super.pubDevUrl,
    required super.githubUrl,
    super.rules,
    super.highlights,
    super.techStack,
    super.siteUrl,
    super.deploySteps,
  });

  factory PackageDetailModel.fromEntity(PackageDetail entity) =>
      PackageDetailModel(
        id: entity.id,
        name: entity.name,
        version: entity.version,
        description: entity.description,
        pubDevUrl: entity.pubDevUrl,
        githubUrl: entity.githubUrl,
        rules: entity.rules.map((r) => LintRuleModel.fromEntity(r)).toList(),
        highlights: entity.highlights,
        techStack: entity.techStack,
        siteUrl: entity.siteUrl,
        deploySteps: entity.deploySteps,
      );

  PackageDetail toEntity() => PackageDetail(
        id: id,
        name: name,
        version: version,
        description: description,
        pubDevUrl: pubDevUrl,
        githubUrl: githubUrl,
        rules: rules.map((r) => LintRuleModel.fromEntity(r).toEntity()).toList(),
        highlights: highlights,
        techStack: techStack,
        siteUrl: siteUrl,
        deploySteps: deploySteps,
      );
}

