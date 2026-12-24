import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

// 상단 오늘 날짜
class TodayHeader extends StatelessWidget {
  const TodayHeader({super.key, required this.dateLabel});

  final String dateLabel;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 64,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const Text('오늘', style: AppTextStyles.title1),
            const SizedBox(width: 8),
            Padding(
              padding: const EdgeInsets.only(bottom: 2),
              child: Text(
                dateLabel,
                style: AppTextStyles.body3.copyWith(color: AppColors.gray1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
