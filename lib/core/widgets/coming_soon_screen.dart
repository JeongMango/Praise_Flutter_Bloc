import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

// 준비 중 화면
class ComingSoonScreen extends StatelessWidget {
  const ComingSoonScreen({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray5,
      body: Center(
        child: Text(
          '$title 화면은 준비 중이에요',
          style: AppTextStyles.body1.copyWith(color: AppColors.gray1),
        ),
      ),
    );
  }
}
