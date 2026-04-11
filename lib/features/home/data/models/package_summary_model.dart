import '../../domain/entities/package_summary.dart';

class PackageSummaryModel extends PackageSummary {
  const PackageSummaryModel({
    required super.id,
    required super.name,
    required super.version,
    required super.description,
    required super.tags,
    required super.pubDevUrl,
    required super.githubUrl,
  });

  factory PackageSummaryModel.fromEntity(PackageSummary entity) {
    return PackageSummaryModel(
      id: entity.id,
      name: entity.name,
      version: entity.version,
      description: entity.description,
      tags: entity.tags,
      pubDevUrl: entity.pubDevUrl,
      githubUrl: entity.githubUrl,
    );
  }

  PackageSummary toEntity() => PackageSummary(
        id: id,
        name: name,
        version: version,
        description: description,
        tags: tags,
        pubDevUrl: pubDevUrl,
        githubUrl: githubUrl,
      );
}
