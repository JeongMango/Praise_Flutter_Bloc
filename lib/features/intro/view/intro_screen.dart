import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/theme/app_colors.dart';
import '../bloc/intro_bloc.dart';

// 인트로 화면
class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => IntroBloc()..add(const IntroStarted()),
      child: const IntroView(),
    );
  }
}

class IntroView extends StatelessWidget {
  const IntroView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<IntroBloc, IntroState>(
      listener: (context, state) {
        // 인트로 끝나면 홈으로
        if (state == IntroState.done) context.go(AppRoutes.home);
      },
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.dark.copyWith(
          statusBarColor: Colors.transparent,
        ),
        child: Scaffold(
          backgroundColor: AppColors.main,
          body: Align(
            // 로고 위치
            alignment: const Alignment(0, -0.073),
            child: SvgPicture.asset(
              AppAssets.logo,
              width: 90,
              height: 108,
              semanticsLabel: '칭찬해',
            ),
          ),
        ),
      ),
    );
  }
}
