import '../../domain/entities/package_detail.dart';
import 'lint_rule_model.dart';

class PackageDetailModel extends PackageDetail {
  const PackageDetailModel({
    required super.id,
    required super.name,
    required super.version,
    required super.description,
    required super.pubDevUrl,
    required super.githubUrl,
    required super.rules,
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
      );

  PackageDetail toEntity() => PackageDetail(
        id: id,
        name: name,
        version: version,
        description: description,
        pubDevUrl: pubDevUrl,
        githubUrl: githubUrl,
        rules: rules
            .map((r) => LintRuleModel.fromEntity(r).toEntity())
            .toList(),
      );
}

