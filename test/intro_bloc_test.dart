import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:praise_flutter_bloc/features/intro/bloc/intro_bloc.dart';

void main() {
  test('처음에는 loading', () {
    final bloc = IntroBloc();
    addTearDown(bloc.close);
    expect(bloc.state, IntroState.loading);
  });

  blocTest<IntroBloc, IntroState>(
    '시작하고 2초 지나면 done',
    build: IntroBloc.new,
    act: (bloc) => bloc.add(const IntroStarted()),
    wait: introDuration,
    expect: () => const [IntroState.done],
  );
}
