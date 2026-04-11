import 'package:equatable/equatable.dart';
import '../../domain/entities/package_detail.dart';

class PackageDetailState extends Equatable {
  final PackageDetail? packageDetail;
  final bool isLoading;
  final String? errorMessage;

  const PackageDetailState({
    required this.packageDetail,
    required this.isLoading,
    this.errorMessage,
  });

  const PackageDetailState.initial()
      : packageDetail = null,
        isLoading = false,
        errorMessage = null;

  PackageDetailState copyWith({
    PackageDetail? packageDetail,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
    bool clearPackageDetail = false,
  }) {
    return PackageDetailState(
      packageDetail: clearPackageDetail
          ? null
          : (packageDetail ?? this.packageDetail),
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [packageDetail, isLoading, errorMessage];
}
