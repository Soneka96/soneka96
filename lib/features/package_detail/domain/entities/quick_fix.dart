import 'package:equatable/equatable.dart';

class QuickFix extends Equatable {
  final String violation;
  final String fix;

  const QuickFix({
    required this.violation,
    required this.fix,
  });

  @override
  List<Object?> get props => [violation, fix];
}
