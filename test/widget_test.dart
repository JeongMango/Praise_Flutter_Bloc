import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:praise_flutter_bloc/app/app.dart';
import 'package:praise_flutter_bloc/features/home/bloc/home_bloc.dart';
import 'package:praise_flutter_bloc/features/home/view/home_screen.dart';
import 'package:praise_flutter_bloc/features/intro/bloc/intro_bloc.dart';
import 'package:praise_flutter_bloc/features/intro/view/intro_screen.dart';

void main() {
  Future<void> openHome(WidgetTester tester) async {
    await tester.pumpWidget(const PraiseApp());
    await tester.pump(introDuration);
    await tester.pumpAndSettle();
  }

  testWidgets('인트로를 2초 보여주고 홈으로 간다', (tester) async {
    await tester.pumpWidget(const PraiseApp());
    expect(find.byType(IntroScreen), findsOneWidget);
    expect(find.byType(SvgPicture), findsOneWidget);

    // 가려진 화면까지 확인
    await tester.pump(introDuration - const Duration(milliseconds: 1));
    expect(find.byType(HomeScreen, skipOffstage: false), findsNothing);

    await tester.pump(const Duration(milliseconds: 1));
    await tester.pumpAndSettle();
    expect(find.byType(IntroScreen), findsNothing);
    expect(find.byType(HomeScreen), findsOneWidget);
  });

  testWidgets('홈 날짜는 앱으로 돌아올 때 새로 읽는다', (tester) async {
    var now = DateTime(2026, 12, 14, 23, 59);
    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider(
          create: (_) => HomeBloc(now: () => now),
          child: const HomeView(),
        ),
      ),
    );
    expect(find.text('12.14 (월)'), findsOneWidget);

    now = DateTime(2026, 12, 15, 0, 1);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(find.text('12.15 (화)'), findsOneWidget);
  });

  testWidgets('칭찬하기를 누르면 탭바가 있는 채로 열린다', (tester) async {
    await openHome(tester);
    await tester.tap(find.text('칭찬하기'));
    await tester.pumpAndSettle();

    expect(find.text('칭찬하기 화면은 준비 중이에요'), findsOneWidget);
    expect(find.bySemanticsLabel('홈'), findsOneWidget);
  });

  testWidgets('하단 탭으로 화면을 오간다', (tester) async {
    await openHome(tester);
    for (final tab in ['달력', '재생', '설정']) {
      await tester.tap(find.bySemanticsLabel(tab));
      await tester.pumpAndSettle();
      expect(find.text('$tab 화면은 준비 중이에요'), findsOneWidget);
    }

    await tester.tap(find.bySemanticsLabel('홈'));
    await tester.pumpAndSettle();
    expect(find.text('칭찬하기'), findsOneWidget);
  });
}
