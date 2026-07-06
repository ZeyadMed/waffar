import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:waffar/core/router/app_router.dart';
import 'package:waffar/core/style/app_colors.dart';
import 'package:waffar/feature/splash/presentation/view/widgets/waffar_animated_logo.dart';
import 'package:waffar/feature/splash/presentation/view_model/cubit/splash_cubit.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SplashCubit()..startSplashScreen(),
      child: BlocListener<SplashCubit, String>(
        listener: (context, state) {
          if (state == 'onboarding') {
            context.go(AppRouter.onboarding);
          } else if (state == 'home') {
            context.go(AppRouter.initialRoot);
          } else if (state == 'login') {
            context.go(AppRouter.login);
          }
        },
        child: Scaffold(
          body: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [AppColors.primaryColor, AppColors.secondaryColor],
              ),
            ),
            child: const Center(
              child: WaffarAnimatedLogo(size: 200),
            ),
          ),
        ),
      ),
    );
  }
}

