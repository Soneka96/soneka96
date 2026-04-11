import 'package:equatable/equatable.dart';
import '../../features/home/presentation/state/home.state.dart';
import '../../features/package_detail/presentation/state/package_detail.state.dart';

class AppState extends Equatable {
  final HomeState homeState;
  final PackageDetailState packageDetailState;

  const AppState({
    required this.homeState,
    required this.packageDetailState,
  });

  factory AppState.initial() => const AppState(
        homeState: HomeState.initial(),
        packageDetailState: PackageDetailState.initial(),
      );

  @override
  List<Object?> get props => [homeState, packageDetailState];
}
