import 'package:equatable/equatable.dart';
import '../../domain/entities/package_summary.dart';

class HomeState extends Equatable {
  final List<PackageSummary> packages;
  final bool isLoading;
  final String? errorMessage;

  const HomeState({
    required this.packages,
    required this.isLoading,
    this.errorMessage,
  });

  const HomeState.initial()
      : packages = const [],
        isLoading = false,
        errorMessage = null;

  HomeState copyWith({
    List<PackageSummary>? packages,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return HomeState(
      packages: packages ?? this.packages,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [packages, isLoading, errorMessage];
}
