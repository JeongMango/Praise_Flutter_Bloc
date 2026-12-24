import 'package:flutter_bloc/flutter_bloc.dart';

part 'intro_event.dart';
part 'intro_state.dart';

const introDuration = Duration(seconds: 2);

class IntroBloc extends Bloc<IntroEvent, IntroState> {
  IntroBloc() : super(IntroState.loading) {
    on<IntroStarted>(_onStarted);
  }

  // 2초 대기 후 완료
  Future<void> _onStarted(IntroStarted event, Emitter<IntroState> emit) async {
    await Future<void>.delayed(introDuration);
    emit(IntroState.done);
  }
}
