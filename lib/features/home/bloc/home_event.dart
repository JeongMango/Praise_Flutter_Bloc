part of 'home_bloc.dart';

sealed class HomeEvent {
  const HomeEvent();
}

// 앱으로 다시 돌아왔을 때
final class HomeResumed extends HomeEvent {
  const HomeResumed();
}
