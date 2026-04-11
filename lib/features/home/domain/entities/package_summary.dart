import 'package:equatable/equatable.dart';

class PackageSummary extends Equatable {
  final String id;
  final String name;
  final String version;
  final String description;
  final List<String> tags;
  final String? pubDevUrl;
  final String githubUrl;
  final String? externalUrl;
  final bool hasDetailPage;

  const PackageSummary({
    required this.id,
    required this.name,
    required this.version,
    required this.description,
    required this.tags,
    this.pubDevUrl,
    required this.githubUrl,
    this.externalUrl,
    this.hasDetailPage = true,
  });

  @override
  List<Object?> get props => [id, name, version, description, tags, pubDevUrl, githubUrl, externalUrl, hasDetailPage];
}
