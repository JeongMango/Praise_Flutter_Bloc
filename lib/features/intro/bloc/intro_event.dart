part of 'intro_bloc.dart';

sealed class IntroEvent {
  const IntroEvent();
}

final class IntroStarted extends IntroEvent {
  const IntroStarted();
}
