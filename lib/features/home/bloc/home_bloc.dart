import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/date_label.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  // 테스트에서 날짜 고정할 때만 넘김
  HomeBloc({DateTime Function() now = DateTime.now})
    : _now = now,
      super(HomeState(dateLabel: formatDateLabel(now()))) {
    on<HomeResumed>(_onResumed);
  }

  final DateTime Function() _now;

  // 날짜 갱신
  void _onResumed(HomeResumed event, Emitter<HomeState> emit) {
    emit(HomeState(dateLabel: formatDateLabel(_now())));
  }
}
