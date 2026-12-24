import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../constants/app_assets.dart';
import '../theme/app_colors.dart';

// 하단 탭바
class AppTabBar extends StatelessWidget {
  const AppTabBar({super.key, required this.currentIndex, required this.onTap});

  final int currentIndex;
  final ValueChanged<int> onTap;

  static const _items = [
    (icon: AppAssets.tabHome, label: '홈'),
    (icon: AppAssets.tabCalendar, label: '달력'),
    (icon: AppAssets.tabPlay, label: '재생'),
    (icon: AppAssets.tabSettings, label: '설정'),
  ];

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.gray5,
        boxShadow: [
          // 위쪽 그림자
          BoxShadow(
            color: AppColors.tabBarShadow,
            offset: Offset(0, -2),
            blurRadius: 6,
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 52,
          child: Row(
            children: [
              for (var i = 0; i < _items.length; i++)
                Expanded(
                  child: Semantics(
                    button: true,
                    selected: i == currentIndex,
                    label: _items[i].label,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => onTap(i),
                      child: Center(
                        child: SvgPicture.asset(
                          _items[i].icon,
                          width: 28,
                          height: 28,
                          colorFilter: ColorFilter.mode(
                            i == currentIndex
                                ? AppColors.mainDark1
                                : AppColors.mainLight1,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
