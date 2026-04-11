import 'package:flutter/material.dart';
import 'package:flutter_redux/flutter_redux.dart';
import '../../../../shared/state/app.state.dart';
import '../state/home.actions.dart';
import '../state/viewmodels/home_viewmodel.dart';
import '../widgets/hero_section.dart';
import '../widgets/packages_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, HomeViewModel>(
      converter: HomeViewModel.fromStore,
      onInit: (store) => store.dispatch(const LoadPackagesAction()),
      builder: (context, vm) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const HeroSection(),
            PackagesSection(packages: vm.packages),
            const SizedBox(height: 80),
          ],
        );
      },
    );
  }
}
