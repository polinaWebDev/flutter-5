import 'package:flutter/material.dart';

import '../data/profile_storage.dart';
import '../viewmodel/app_view_model.dart';
import 'auth_screen.dart';
import 'home_screen.dart';

//решает какой экран показать в зависимости от авторизации
class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  final viewModel = AppViewModel(ProfileStorage());

  @override
  void initState() {
    super.initState();
    viewModel.init();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        if (viewModel.loading) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        if (!viewModel.authorized) {
          return AuthScreen(viewModel: viewModel);
        }
        return HomeScreen(viewModel: viewModel);
      },
    );
  }
}
