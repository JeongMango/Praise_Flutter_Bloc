import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:praise_flutter_bloc/core/utils/date_label.dart';
import 'package:praise_flutter_bloc/features/home/bloc/home_bloc.dart';

void main() {
  test('날짜는 "MM.dd (요일)" 형식', () {
    expect(formatDateLabel(DateTime(2026, 12, 14)), '12.14 (월)');
    expect(formatDateLabel(DateTime(2027, 1, 3)), '01.03 (일)');
  });

  late DateTime now;
  setUp(() => now = DateTime(2026, 12, 14, 23, 59));

  test('처음부터 오늘 날짜가 들어 있음', () {
    final bloc = HomeBloc(now: () => now);
    addTearDown(bloc.close);
    expect(bloc.state, const HomeState(dateLabel: '12.14 (월)'));
  });

  blocTest<HomeBloc, HomeState>(
    '자정이 지나 돌아오면 새 날짜',
    build: () => HomeBloc(now: () => now),
    act: (bloc) {
      now = DateTime(2026, 12, 15, 0, 1);
      bloc.add(const HomeResumed());
    },
    expect: () => const [HomeState(dateLabel: '12.15 (화)')],
  );
}
