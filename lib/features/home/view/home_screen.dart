import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/router.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/refresh_on_resume.dart';
import '../../../core/widgets/today_header.dart';
import '../bloc/home_bloc.dart';

// 홈 화면
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeBloc(),
      child: const HomeView(),
    );
  }
}

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: RefreshOnResume(
        onResume: () => context.read<HomeBloc>().add(const HomeResumed()),
        child: Scaffold(
          backgroundColor: AppColors.gray5,
          body: SafeArea(
            bottom: false,
            child: Column(
              children: [
                // 상단 날짜
                BlocBuilder<HomeBloc, HomeState>(
                  builder: (context, state) =>
                      TodayHeader(dateLabel: state.dateLabel),
                ),
                // 고래, 문구, 칭찬하기 버튼
                Expanded(
                  child: Align(
                    alignment: const Alignment(0, -0.121),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(
                          AppAssets.homeWhale,
                          width: 102,
                          height: 120,
                          fit: BoxFit.cover,
                        ),
                        const SizedBox(height: 28),
                        const Text(
                          '오늘도 수고한 나에게\n칭찬 한마디 건네볼까요?',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.body2,
                        ),
                        const SizedBox(height: 28),
                        _PraiseButton(
                          onTap: () => context.go(AppRoutes.praise),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// 칭찬하기 버튼
class _PraiseButton extends StatelessWidget {
  const _PraiseButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textStyle = AppTextStyles.body1.copyWith(color: AppColors.gray5);
    return Material(
      color: AppColors.main,
      borderRadius: BorderRadius.circular(30),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          width: 255,
          height: 56,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox.square(
                dimension: 20,
                child: Center(
                  child: Text(
                    '+',
                    style: textStyle.copyWith(fontSize: 20, height: 1),
                  ),
                ),
              ),
              const SizedBox(width: 2),
              Text('칭찬하기', style: textStyle),
            ],
          ),
        ),
      ),
    );
  }
}
