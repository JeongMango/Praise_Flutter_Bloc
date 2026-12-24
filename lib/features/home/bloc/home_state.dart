part of 'home_bloc.dart';

final class HomeState extends Equatable {
  const HomeState({required this.dateLabel});

  // 오늘 날짜
  final String dateLabel;

  @override
  List<Object> get props => [dateLabel];
}
