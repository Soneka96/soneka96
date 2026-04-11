import '../../domain/entities/package_detail.dart';

class LoadPackageDetailAction {
  final String packageId;
  const LoadPackageDetailAction({required this.packageId});
}

class LoadPackageDetailSuccessAction {
  final PackageDetail packageDetail;
  const LoadPackageDetailSuccessAction({required this.packageDetail});
}

class LoadPackageDetailFailureAction {
  final String message;
  const LoadPackageDetailFailureAction({required this.message});
}
