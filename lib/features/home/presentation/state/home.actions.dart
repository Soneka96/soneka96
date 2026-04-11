import '../../domain/entities/package_summary.dart';

class LoadPackagesAction {
  const LoadPackagesAction();
}

class LoadPackagesSuccessAction {
  final List<PackageSummary> packages;
  const LoadPackagesSuccessAction({required this.packages});
}

class LoadPackagesFailureAction {
  final String message;
  const LoadPackagesFailureAction({required this.message});
}
